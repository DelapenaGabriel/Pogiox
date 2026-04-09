const freqs = [440];
const durationSecs = 0.03;
const volume = 0.2;
const waveType = 'square';
const slide = false;

const sampleRate = 44100;
const numSamples = Math.floor(sampleRate * durationSecs);

for (let i = 0; i < numSamples; i++) {
    let envelope = 1;
    if (!slide && freqs.length > 1) {
    const noteSamples = numSamples / freqs.length;
    const noteI = i % noteSamples;
    envelope = Math.min(1, noteI / (sampleRate * 0.01)) * 
                Math.min(1, (noteSamples - noteI) / (sampleRate * 0.05));
    } else {
    envelope = Math.min(1, i / (sampleRate * 0.01)) *
                Math.min(1, (numSamples - i) / (sampleRate * 0.05));
    }
    if (i % 200 === 0) console.log(i, envelope);
}
