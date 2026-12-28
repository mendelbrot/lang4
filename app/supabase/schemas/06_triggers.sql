create trigger trg_categories_updated_at
  before update on public.categories
  for each row execute function public.set_updated_at();

create trigger trg_words_updated_at
  before update on public.words
  for each row execute function public.set_updated_at();

create trigger trg_groups_updated_at
  before update on public.groups
  for each row execute function public.set_updated_at();

create trigger trg_word_groups_updated_at
  before update on public.word_groups
  for each row execute function public.set_updated_at();

create trigger trg_relation_types_updated_at
  before update on public.relation_types
  for each row execute function public.set_updated_at();

create trigger trg_word_relations_updated_at
  before update on public.word_relations
  for each row execute function public.set_updated_at();

create trigger trg_examples_updated_at
  before update on public.examples
  for each row execute function public.set_updated_at();

create trigger trg_word_examples_updated_at
  before update on public.word_examples
  for each row execute function public.set_updated_at();

create trigger trg_example_groups_updated_at
  before update on public.example_groups
  for each row execute function public.set_updated_at();

create trigger trg_phonemes_updated_at
  before update on public.phonemes
  for each row execute function public.set_updated_at();

create trigger trg_sound_features_updated_at
  before update on public.sound_features
  for each row execute function public.set_updated_at();

create trigger trg_word_sound_features_updated_at
  before update on public.word_sound_features
  for each row execute function public.set_updated_at();

create trigger trg_phoneme_sound_features_updated_at
  before update on public.phoneme_sound_features
  for each row execute function public.set_updated_at();

create trigger trg_pages_updated_at
  before update on public.pages
  for each row execute function public.set_updated_at();

create trigger trg_phonemes_validate_strokes
  before insert or update on public.phonemes
  for each row execute function public.validate_stroke_segments();

create trigger trg_word_relations_rules
  before insert or update on public.word_relations
  for each row execute function public.enforce_word_relation_rules();
