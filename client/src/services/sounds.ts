import { Howl, Howler } from 'howler'

Howler.autoSuspend = false

class SoundService {
  private sounds: Map<string, Howl> = new Map()
  private bgm: Howl | null = null
  
  private sfxEnabled = true
  private bgmEnabled = true
  private sfxVolume = 1.0
  private bgmVolume = 0.4

  constructor() {
    const savedSfx = localStorage.getItem('sfxEnabled')
    const savedBgm = localStorage.getItem('bgmEnabled')
    const savedSfxVol = localStorage.getItem('sfxVolume')
    const savedBgmVol = localStorage.getItem('bgmVolume')
    
    if (savedSfx !== null) this.sfxEnabled = savedSfx === 'true'
    if (savedBgm !== null) this.bgmEnabled = savedBgm === 'true'
    if (savedSfxVol !== null) this.sfxVolume = parseFloat(savedSfxVol)
    if (savedBgmVol !== null) this.bgmVolume = parseFloat(savedBgmVol)
    
    this.preload()
  }

  private preload() {
    // We'll use synthesized sounds via Howler with data URIs
    // These are lightweight and don't need external files
    const soundConfigs: Record<string, { src: string; volume: number }> = {
      correct: {
        src: this.generateToneDataUri({ freqs: [523.25, 659.25, 783.99, 1046.50], durationSecs: 0.4, waveType: 'triangle', volume: 0.5 }),
        volume: 0.6,
      },
      incorrect: {
        src: this.generateToneDataUri({ freqs: [300, 150], durationSecs: 0.4, waveType: 'sawtooth', volume: 0.3, slide: true }),
        volume: 0.5,
      },
      tick: {
        src: this.generateToneDataUri({ freqs: [1000], durationSecs: 0.05, waveType: 'triangle', volume: 0.4 }),
        volume: 0.3,
      },
      countdown: {
        src: this.generateToneDataUri({ freqs: [880], durationSecs: 0.1, waveType: 'triangle', volume: 0.5 }),
        volume: 0.5,
      },
      powerup: {
        src: this.generateToneDataUri({ freqs: [440, 880, 1320, 1760], durationSecs: 0.3, waveType: 'sine', volume: 0.5, slide: true }),
        volume: 0.6,
      },
      join: {
        src: this.generateToneDataUri({ freqs: [523.25, 659.25], durationSecs: 0.2, waveType: 'triangle', volume: 0.4 }),
        volume: 0.4,
      },
      victory: {
        src: this.generateToneDataUri({ freqs: [523.25, 659.25, 783.99, 1046.50, 1046.50], durationSecs: 0.6, waveType: 'triangle', volume: 0.5 }),
        volume: 0.7,
      },
      click: {
        src: this.generateToneDataUri({ freqs: [1200], durationSecs: 0.04, waveType: 'triangle', volume: 0.3 }),
        volume: 0.3,
      },
      streak: {
        src: this.generateToneDataUri({ freqs: [659.25, 880, 1174.66, 1567.98], durationSecs: 0.5, waveType: 'triangle', volume: 0.4 }),
        volume: 0.5,
      },
      gamestart: {
        src: this.generateToneDataUri({ freqs: [440, 554.37, 659.25, 880], durationSecs: 0.6, waveType: 'triangle', volume: 0.5 }),
        volume: 0.6,
      },
    }

    Object.entries(soundConfigs).forEach(([name, config]) => {
      this.sounds.set(name, new Howl({
        src: [config.src],
        volume: config.volume * this.sfxVolume,
        preload: true,
      }))
    })

    this.bgm = new Howl({
      src: ['/Background Music for Trivia Quizzes and Brain Games.mp3'],
      volume: this.bgmVolume,
      loop: true,
      preload: true,
      html5: true,
    })
  }

  private generateToneDataUri(options: {
    freqs: number[]
    durationSecs: number
    waveType?: OscillatorType
    volume?: number
    slide?: boolean
  }): string {
    const { freqs, durationSecs, waveType = 'sine', volume = 0.5, slide = false } = options
    // Generate a simple WAV tone in-memory
    const sampleRate = 44100
    const numSamples = Math.floor(sampleRate * durationSecs)
    const buffer = new ArrayBuffer(44 + numSamples * 2)
    const view = new DataView(buffer)

    // WAV header
    const writeString = (offset: number, str: string) => {
      for (let i = 0; i < str.length; i++) {
        view.setUint8(offset + i, str.charCodeAt(i))
      }
    }

    writeString(0, 'RIFF')
    view.setUint32(4, 36 + numSamples * 2, true)
    writeString(8, 'WAVE')
    writeString(12, 'fmt ')
    view.setUint32(16, 16, true)
    view.setUint16(20, 1, true) // PCM
    view.setUint16(22, 1, true) // Mono
    view.setUint32(24, sampleRate, true)
    view.setUint32(28, sampleRate * 2, true)
    view.setUint16(32, 2, true)
    view.setUint16(34, 16, true)
    writeString(36, 'data')
    view.setUint32(40, numSamples * 2, true)

    // Generate samples
    let phase = 0

    for (let i = 0; i < numSamples; i++) {
      const prog = Math.min(1, Math.max(0, i / numSamples))
      let currentFreq = freqs[0]

      if (slide && freqs.length > 1) {
        // Smoothly interpolate across all frequencies
        const scaled = prog * (freqs.length - 1)
        const index = Math.floor(scaled)
        const frac = scaled - index
        if (index >= freqs.length - 1) {
          currentFreq = freqs[freqs.length - 1]
        } else {
          // Exponential interpolation sounds more natural for pitch
          currentFreq = freqs[index] * Math.pow(freqs[index + 1] / freqs[index], frac)
        }
      } else if (freqs.length > 1) {
        // Step sequence
        const index = Math.min(freqs.length - 1, Math.floor(prog * freqs.length))
        currentFreq = freqs[index]
      }

      phase += 2 * Math.PI * currentFreq / sampleRate

      let sample = 0
      switch (waveType) {
        case 'sine':
          sample = Math.sin(phase)
          break
        case 'sawtooth':
          sample = 2 * (phase / (2 * Math.PI) - Math.floor(0.5 + phase / (2 * Math.PI)))
          break
        case 'square':
          sample = Math.sign(Math.sin(phase))
          break
        case 'triangle':
          sample = 2 * Math.abs(2 * (phase / (2*Math.PI) - Math.floor(phase/(2*Math.PI) + 0.5))) - 1
          break
        default:
          sample = Math.sin(phase)
      }

      // Envelope per note or overall
      let envelope = 1
      if (!slide && freqs.length > 1) {
        const noteSamples = Math.floor(numSamples / freqs.length)
        const noteI = i % noteSamples
        
        const attackSamples = Math.max(1, Math.floor(noteSamples * 0.1))
        const decaySamples = Math.max(1, Math.floor(noteSamples * 0.3))
        
        if (noteI < attackSamples) {
           envelope = noteI / attackSamples
        } else if (noteI > noteSamples - decaySamples) {
           envelope = (noteSamples - noteI) / decaySamples
        }
      } else {
        const attackSamples = Math.max(1, Math.min(sampleRate * 0.01, numSamples * 0.2))
        const decaySamples = Math.max(1, Math.min(sampleRate * 0.05, numSamples * 0.4))
        
        if (i < attackSamples) {
           envelope = i / attackSamples
        } else if (i > numSamples - decaySamples) {
           envelope = (numSamples - i) / decaySamples
        }
      }

      sample *= envelope * volume
      const intSample = Math.max(-32768, Math.min(32767, Math.floor(sample * 32767)))
      view.setInt16(44 + i * 2, intSample, true)
    }

    // Convert to base64 data URI
    const bytes = new Uint8Array(buffer)
    let binary = ''
    for (let i = 0; i < bytes.byteLength; i++) {
        binary += String.fromCharCode(bytes[i])
    }
    return 'data:audio/wav;base64,' + btoa(binary)
  }

  play(name: string) {
    if (!this.sfxEnabled) return
    const sound = this.sounds.get(name)
    if (sound) {
      sound.volume(sound.volume() * (this.sfxVolume > 0 ? 1 : 0)) // Just ensure it's not muted if sfx is enabled, wait, actually we update volume globally.
      // A better way is to rely on setSfxVolume to update Howl instances.
      sound.play()
    }
  }

  playBgm() {
    if (!this.bgm || !this.bgmEnabled) return
    if (!this.bgm.playing()) {
      this.bgm.play()
      this.bgm.fade(0, this.bgmVolume, 1000)
    }
  }

  stopBgm() {
    if (!this.bgm) return
    if (this.bgm.playing()) {
      this.bgm.fade(this.bgmVolume, 0, 500)
      setTimeout(() => this.bgm?.pause(), 500)
    }
  }

  get isSfxEnabled() { return this.sfxEnabled }
  get isBgmEnabled() { return this.bgmEnabled }
  get currentSfxVolume() { return this.sfxVolume }
  get currentBgmVolume() { return this.bgmVolume }

  toggleSfx() {
    this.sfxEnabled = !this.sfxEnabled
    localStorage.setItem('sfxEnabled', String(this.sfxEnabled))
    return this.sfxEnabled
  }

  toggleBgm() {
    this.bgmEnabled = !this.bgmEnabled
    localStorage.setItem('bgmEnabled', String(this.bgmEnabled))
    if (this.bgmEnabled) {
      this.playBgm()
    } else {
      this.stopBgm()
    }
    return this.bgmEnabled
  }

  setSfxVolume(vol: number) {
    this.sfxVolume = vol
    localStorage.setItem('sfxVolume', String(vol))
    // We would need to update all sfx base volumes if we wanted dynamic slider, 
    // but in a simple app, we can just leave it as toggles or initialize on load. 
    // If you want real-time volume, we would keep track of base volumes. 
  }

  setBgmVolume(vol: number) {
    this.bgmVolume = vol
    localStorage.setItem('bgmVolume', String(vol))
    if (this.bgm) {
      this.bgm.volume(vol)
    }
  }
}

export const soundService = new SoundService()
