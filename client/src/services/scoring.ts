// ============================================================
// Scoring Utilities
// ============================================================

// === Trivia Blitz (legacy, kept for trivia mode) ===

export function calculateRankingScore(
  submittedOrderedIds: string[],
  correctOptions: { id: string; correct_rank: number }[]
): number {
  let score = 0;
  const maxScorePerItem = 1000;
  const totalItems = correctOptions.length;
  if (totalItems === 0) return 0;

  submittedOrderedIds.forEach((submittedId, submittedIndex) => {
    const submittedRank = submittedIndex + 1;
    const correctItem = correctOptions.find(opt => opt.id === submittedId);
    if (!correctItem) return;

    const actualRank = correctItem.correct_rank;
    const distance = Math.abs(submittedRank - actualRank);
    const penaltyRatio = distance / totalItems;
    const itemScore = Math.max(0, maxScorePerItem - (maxScorePerItem * penaltyRatio));
    score += Math.round(itemScore);
  });

  return score;
}

// === Worst-Case Scenario — Victim Wheel Modifiers ===

export type WheelModifier = 'standard' | 'bad_is_good' | 'score_your_chips'

/**
 * Calculate a Guesser's score by comparing their ranking to the Victim's.
 *
 * @param guesserRanking  - Ordered array of option IDs as the guesser submitted
 * @param victimRanking   - Ordered array of option IDs as the victim ranked them
 * @param modifier        - The wheel modifier for this round
 * @returns               - Points earned this round
 *
 * Modifiers:
 *  - standard:         1 point per exact position match
 *  - bad_is_good:      2 bonus pts for matching #1 (Least Bad), 1 pt for others
 *  - score_your_chips: Points = rank number of matched position (match #5 → 5 pts)
 */
export function calculateWCSScore(
  guesserRanking: string[],
  victimRanking: string[],
  modifier: WheelModifier
): number {
  if (guesserRanking.length === 0 || victimRanking.length === 0) return 0;

  switch (modifier) {
    case 'standard':
      return guesserRanking.reduce(
        (pts, id, i) => pts + (id === victimRanking[i] ? 1 : 0),
        0
      );

    case 'bad_is_good':
      return guesserRanking.reduce((pts, id, i) => {
        if (id !== victimRanking[i]) return pts;
        // Matching the #1 position (Least Bad) awards 2 bonus points
        return pts + (i === 0 ? 3 : 1);
      }, 0);

    case 'score_your_chips':
      // Points equal the rank number of the matched position
      // Position 0 → rank 1 → 1pt, Position 4 → rank 5 → 5pts
      return guesserRanking.reduce(
        (pts, id, i) => pts + (id === victimRanking[i] ? (i + 1) : 0),
        0
      );
  }
}

/**
 * Calculate the Victim's score for the round.
 * Rule: Victim scores points equal to the highest-scoring Guesser.
 */
export function calculateVictimScore(guesserScores: number[]): number {
  if (guesserScores.length === 0) return 0;
  return Math.max(...guesserScores);
}
