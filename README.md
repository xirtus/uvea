<h1 align="center">Uvea</h1>

<p align="center"><b>Procedural eyes for games, grown from anatomy and lit by real optics. People and 113 animals.</b></p>

<p align="center"><img src="docs/media/eyes.jpg" alt="Three human eyes side by side, hazel, blue and brown, each with a clear corneal glint, iris fibres and fine vessels in the white" width="100%"></p>

> **This repository is a copy.** Uvea is edited in [Foreplay](https://github.com/xirtus/Foreplay) (`crates/foreplay-eyes`) and copied here automatically every few hours, after its tests pass. A change made here is overwritten by the next copy, so please send it to Foreplay instead.

---

There are no eye textures in this repository. An eye here is a recipe: the size of the ball and the cornea, how much melanin is in the iris, how the white's vessels branch. The code grows that recipe into an eye, then follows light through it.

- **Anatomy.** Two shells, as in a real eye: the white sphere with the steeper corneal dome on it, and inside, a nearly flat iris resting on the lens with the pupil hole. Adult sizes in millimetres.
- **Iris.** Fibres, the collarette, crypts, furrows, the pupillary ruff and freckles, grown on a polar grid with their height.
- **Colour.** From how a real iris gets its colour: blue scattering in the stroma, brown eumelanin and yellow lipochrome. Eight presets from blue to dark brown, and every mix between.
- **White.** Branching vessels grown from the corners, a deeper blush, and a tint that changes with age.
- **Light.** Refraction through the front and back of the cornea onto the iris, the light it focuses on the far side of the iris, the dark limbal ring, the tear film's reflection, and light soaking into the white.
- **Animals.** The same eye for 113 animals: bigger corneas, brown whites, bars, slits and ovals for pupils.

<p align="center"><img src="docs/media/colours.jpg" alt="The eight iris presets in a stand-in socket: blue, grey, green, hazel, amber, light brown, brown and dark brown" width="100%"></p>

## Use it

You need [Rust](https://rustup.rs) and nothing else:

```sh
git clone https://github.com/xirtus/uvea && cd uvea
cargo run --release -p foreplay-eyes --example eye_macro -- eyes.png all       # all eight colours
cargo run --release -p foreplay-eyes --example eye_macro -- hazel.png hazel    # one close-up
cargo run --release -p foreplay-eyes --example eye_bake -- eye hazel 2048      # PBR maps for any engine
```

`eye_bake` writes `eye_albedo.png`, `eye_normal.png`, `eye_occlusion.png` and `eye_roughness.png` for a plain eyeball mesh with front-projected UVs.

In your own program:

```toml
[dependencies]
foreplay-eyes = { git = "https://github.com/xirtus/uvea" }
```

```rust
use foreplay_eyes::{AnimalEye, EYE_WGSL, EyeRecipe, IrisPreset, UvLayout};

// A pair of hazel eyes. Another seed grows another iris.
let (left, right) = EyeRecipe::preset(IrisPreset::Hazel, 7).build_pair();

// Textures for an engine that draws the eyeball with ordinary PBR.
let maps = left.bake(&UvLayout::default(), 2048, 0.45);

// Or the real optics on the GPU: the grown layers plus a WGSL shader.
let (tiger, _) = EyeRecipe::animal(AnimalEye::Tiger, 1).build_pair();
let picture = tiger.picture(1024);
let shader = EYE_WGSL;
```

`Eye::trace` follows one view ray through the eye on the CPU, for offline pictures and as the reference the shader is checked against.

## Where it is used

In [Foreplay](https://github.com/xirtus/Foreplay), Uvea is the eye of every person ([Genny](https://github.com/xirtus/genny)), every animal ([Fauna](https://github.com/xirtus/fauna)), and imported characters, whose painted eyes it can replace with baked maps.

## The whole stack

Each of these does one thing well. They were made to work together, and they meet in Foreplay.

| | What it makes | |
| --- | --- | --- |
| **[Foreplay](https://github.com/xirtus/Foreplay)** | The game engine where all of these meet | **Start here** for a whole game |
| **[Genny](https://github.com/xirtus/genny)** | People, from bones to skin | Whose eyes Uvea grows |
| **[Fauna](https://github.com/xirtus/fauna)** | Animals, from bones to fur and feathers | 113 of them look through Uvea |
| **[Uvea](https://github.com/xirtus/uvea)** | Eyes for people and animals, grown and lit by real optics | You are here |
| **[Flora](https://github.com/xirtus/flora)** | Trees, plants and forests | |
| **[Instinct](https://github.com/xirtus/instinct)** | How bodies move: walking, swimming, flying, faces | Where the eyes look |
| **[Eris](https://github.com/xirtus/eris)** | What people and animals want, and what they decide to do | |
| **[MapSynth](https://github.com/xirtus/mapsynth)** | Materials grown from math, no photo textures | |
| **[Tessera](https://github.com/xirtus/Tessera)** | A million small things, each at the detail you can see | |
| **[Iguazu](https://github.com/xirtus/iguazu)** | Particles that touch the world and stay where they land | |
| **[Neptune](https://github.com/xirtus/neptune)** | Water: oceans, rivers and waterfalls | |
| **[RockForge](https://github.com/xirtus/rockforge)** | Rocks that split, weather and crack | |
| **[Miss Daisy](https://github.com/xirtus/missdaisy)** | Cars, suspension and driving | |

## Licence

[MPL-2.0](LICENSE): use it in any game, open or closed; changes to these files stay open. Nothing here is copied from another product. The shapes come from published ocular anatomy and the methods are standard optics.
