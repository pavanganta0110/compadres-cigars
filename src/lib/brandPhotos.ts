export type Photo = { src: string; alt: string; pos?: string; /** CSS aspect-ratio for the beside-the-story slot, e.g. "2 / 3", so a tall photo is shown whole. */ ratio?: string };
export type BrandPhotos = {
  /** Hero background for a brand that has no banner photo set in the database. */
  hero?: Photo;
  /** Sits beside the brand story. */
  side?: Photo;
  /** A full-width photo between the story and the boxes. */
  band?: Photo;
  /** A short row after the boxes. */
  strip?: { eyebrow: string; photos: Photo[]; /** Portrait photos: tiles keep a 3:4 shape instead of a fixed height. */ tall?: boolean };
};

/** Brand-page photography, keyed by brand slug. Photos are spread through the page instead of stacked in one place. */
export const BRAND_PHOTOS: Record<string, BrandPhotos> = {
  "ronald-isley": {
    side: { src: "/images/isley-laughing.jpg", alt: "Ronald Isley in aviator sunglasses and a white suit, smiling as he holds a cigar", pos: "60% 40%", ratio: "8 / 7" },
  },
  sugarhill: {
    side: { src: "/images/sugarhill-group-portrait.jpg", alt: "Five men in sunglasses and hats posing together in a bright room", pos: "50% 30%" },
    band: { src: "/images/sugarhill-bw-skull-cane.jpg", alt: "Members of the Sugarhill Gang in black and white, one holding a gold skull-topped cane", pos: "40% 30%" },
    strip: {
      eyebrow: "From the archive",
      photos: [
        { src: "/images/sugarhill-woman-floral-dress.jpg", alt: "A woman in an orange and navy floral wrap dress and strappy heels, posing against a blue backdrop", pos: "50% 30%" },
        { src: "/images/sugarhill-woman-car-bw.jpg", alt: "A smiling woman in a beret and plaid trousers stepping out of a car on a city street, in black and white", pos: "50% 20%" },
        { src: "/images/sugarhill-woman-award-bw.jpg", alt: "A woman in a studded jacket and tall boots holding a framed gold record plaque, in black and white", pos: "50% 25%" },
        { src: "/images/sugarhill-woman-purple-jacket.jpg", alt: "A smiling woman in a purple jacket and large hoop earrings leaning on an orange armchair beside red poinsettias", pos: "50% 40%" },
      ],
    },
  },
  "ruff-ryders-cigars": {
    side: { src: "/images/ruff-ryders-waah-dean.jpg", alt: "Joaquin “Waah” Dean of Ruff Ryders in a navy blazer and white shirt", pos: "50% 25%", ratio: "5 / 6" },
    band: { src: "/images/ruff-ryders-wheelie.jpg", alt: "A rider pulling a wheelie on a motorcycle beside a stadium at dusk, in black and white", pos: "30% 60%" },
    strip: {
      eyebrow: "The family",
      photos: [
        { src: "/images/ruff-ryders-dmx.jpg", alt: "DMX shouting, wearing a heavy chain, with his name in black lettering", pos: "65% 30%" },
        { src: "/images/ruff-ryders-eve.jpg", alt: "Eve performing on stage with a microphone, in long black gloves", pos: "45% 30%" },
        { src: "/images/ruff-ryders-the-lox.jpg", alt: "The three members of The LOX performing on stage in black varsity jackets", pos: "50% 35%" },
        { src: "/images/ruff-ryders-swizz-beatz.jpg", alt: "Swizz Beatz in round goggles, a green-brimmed cap and a leather jacket", pos: "50% 30%" },
        { src: "/images/ruff-ryders-drag-on.jpg", alt: "Drag-On in sunglasses and a New York cap outside a brick warehouse", pos: "45% 30%" },
        { src: "/images/ruff-ryders-riders.jpg", alt: "Ruff Ryders riders in black jackets with the silver R, heading down a highway on motorcycles", pos: "60% 50%" },
      ],
    },
  },
  "compadres-cigars": {
    hero: { src: "/images/compadres-hero-cigar-whiskey.jpg", alt: "", pos: "50% 50%" },
    side: { src: "/images/compadres-still-life.jpg", alt: "A vintage typewriter, a framed old portrait, a hand-carved Compadres ashtray with a cigar resting on it, two glasses of amber liqueur and two Compadres cigars on a weathered wooden table", pos: "50% 50%", ratio: "2 / 3" },
    band: { src: "/images/compadres-lounge-red.jpg", alt: "A hand-carved Compadres ashtray with cigars resting on it, an open Compadres box and a Gran Corona box on the table, a woman in a red dress holding a cigar behind them", pos: "50% 62%" },
  },
  "jet-smoke-cigars": {
    hero: { src: "/images/jet-smoke-founders.jpg", alt: "", pos: "50% 38%" },
    side: { src: "/images/jet-smoke-basketball.jpg", alt: "A man in a black shirt lining up a jump shot with a basketball held over his head", pos: "50% 30%" },
  },
};
