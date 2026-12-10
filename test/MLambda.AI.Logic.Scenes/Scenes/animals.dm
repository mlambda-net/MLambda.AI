-- animals.dm — a thing belongs to the kinds its kinds belong to (rules/Animals.hs), and the theorems of Animals.hp.
dream "animals"
library "MLambda.AI.Logic.Scenes.Asked"

scene "what we were told is still true, and climbing reaches the kind nobody mentioned"
  when  call ask "Animals" "Thing(fluffy); Thing(tweety); Thing(cat); Thing(bird); Thing(animal); KindOf(cat, animal); KindOf(bird, animal); Known(fluffy, cat); Known(tweety, bird)" "kinds" "fluffy" "kind"
  then  value says "animal, cat"

scene "classification does not run downwards: tweety is an animal and a bird, never a cat"
  when  call ask "Animals" "Thing(fluffy); Thing(tweety); Thing(cat); Thing(bird); Thing(animal); KindOf(cat, animal); KindOf(bird, animal); Known(fluffy, cat); Known(tweety, bird)" "kinds" "tweety" "kind"
  then  value says "animal, bird"

scene "climbing goes as far as the kinds go"
  when  call ask "Animals" "Thing(fluffy); Thing(cat); Thing(animal); Thing(living_thing); Known(fluffy, cat); KindOf(cat, animal); KindOf(animal, living_thing)" "kinds" "fluffy" "kind"
  then  value says "animal, cat, living_thing"

scene "knowledge told before the kind it climbs to is only what was told"
  when  call ask "Animals" "Thing(rex); Thing(dog); Known(rex, dog)" "kinds" "rex" "kind"
  then  value says "dog"

scene "and knowledge added later is derived over"
  when  call askAfter "Animals" "Thing(rex); Thing(dog); Known(rex, dog)" "Thing(animal); KindOf(dog, animal)" "kinds" "rex" "kind"
  then  value says "animal, dog"

scene "the same relation answers from the other end"
  when  call ask "Animals" "Thing(fluffy); Thing(tweety); Thing(cat); Thing(bird); Thing(animal); KindOf(cat, animal); KindOf(bird, animal); Known(fluffy, cat); Known(tweety, bird)" "members" "animal" "who"
  then  value says "fluffy, tweety"

scene "and a kind has only the members placed under it"
  when  call ask "Animals" "Thing(fluffy); Thing(tweety); Thing(cat); Thing(bird); Thing(animal); KindOf(cat, animal); KindOf(bird, animal); Known(fluffy, cat); Known(tweety, bird)" "members" "cat" "who"
  then  value says "fluffy"

scene "a creature nobody classified has no kinds"
  when  call ask "Animals" "Thing(mystery)" "kinds" "mystery" "kind"
  then  value says "(nothing)"

scene "Animals.hp has these theorems, in this order"
  when  call claims "Animals"
  then  value says "what_is_known_is_so, a_cat_is_an_animal, classification_climbs_twice, an_animal_found_automatically"

scene "theorem what_is_known_is_so"
  when  call status "Animals" "what_is_known_is_so"
  then  value says "Proved"

scene "theorem a_cat_is_an_animal"
  when  call status "Animals" "a_cat_is_an_animal"
  then  value says "Proved"

scene "theorem classification_climbs_twice"
  when  call status "Animals" "classification_climbs_twice"
  then  value says "Proved"

scene "theorem an_animal_found_automatically"
  when  call status "Animals" "an_animal_found_automatically"
  then  value says "Proved"

scene "a theorem is judged as a theorem by its own name"
  when  call kindOf "Animals" "a_cat_is_an_animal"
  then  value says "theorem"
