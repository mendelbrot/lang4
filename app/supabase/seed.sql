-- Auto-generated starter seed (batched multi-row INSERTs)
-- Re-generate with: python3 app/scripts/generate_seed.py

begin;

-- Clear existing data cleanly before re-seeding
truncate table
  public.word_sound_features,
  public.phoneme_sound_features,
  public.sound_features,
  public.example_groups,
  public.word_examples,
  public.examples,
  public.word_relations,
  public.relation_types,
  public.word_groups,
  public.groups,
  public.words,
  public.categories,
  public.phonemes,
  public.pages
cascade;

insert into public.sound_features (id, name, description, opposite_feature_id) values
  ('22a6febe-e219-5943-a202-f833db2d0c26', 'soft', 'rounded, smooth, gentle, yielding', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('a9916536-1dd4-5369-b5fc-81c516295106', 'sharp', 'pointy, angular, crisp, forceful', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('f38ed3d8-694a-5137-8766-a6ee38284c41', 'high', 'high, small, bright, light, quick', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('6671b722-f480-5fc3-9bfb-664d5434341b', 'low', 'low, big, heavy, dark, grounded', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('8fa5993d-d556-5f13-b24c-b73766385cb9', 'flow', 'flowing, airy, liquid, continuous motion', NULL);

insert into public.phonemes (id, position, character, stroke_segments, complement_phoneme_id) values
  ('0d1b71ee-2546-54ac-a8a5-388ed4d0a12d', 'onset'::public.enum_phoneme_position, 'p', array['00.10']::text[], '25a55907-588e-5e44-bb1e-79d285548640'),
  ('25a55907-588e-5e44-bb1e-79d285548640', 'onset'::public.enum_phoneme_position, 'b', array['00.10', '02.11']::text[], '0d1b71ee-2546-54ac-a8a5-388ed4d0a12d'),
  ('7a185202-2fbe-52b7-8302-80786a471bde', 'onset'::public.enum_phoneme_position, 'f', array['00.10', '00.11']::text[], 'a232e2fd-e0f8-53fa-a387-9f107aeac6b0'),
  ('a232e2fd-e0f8-53fa-a387-9f107aeac6b0', 'onset'::public.enum_phoneme_position, 'v', array['00.10', '00.11', '02.11']::text[], '7a185202-2fbe-52b7-8302-80786a471bde'),
  ('b5e3bb0c-5e0d-5959-949c-e3e7b52e9d36', 'onset'::public.enum_phoneme_position, 't', array['00.02']::text[], 'e837c6ff-e723-5c77-8b97-04add4e3ceab'),
  ('e837c6ff-e723-5c77-8b97-04add4e3ceab', 'onset'::public.enum_phoneme_position, 'd', array['00.02', '02.11']::text[], 'b5e3bb0c-5e0d-5959-949c-e3e7b52e9d36'),
  ('fde0d445-e2a2-5ae1-a1d9-4484dbc5b607', 'onset'::public.enum_phoneme_position, 's', array['00.02', '00.11']::text[], '906ca4de-c30b-5f48-824e-f635f9c58eee'),
  ('906ca4de-c30b-5f48-824e-f635f9c58eee', 'onset'::public.enum_phoneme_position, 'z', array['00.02', '00.11', '02.11']::text[], 'fde0d445-e2a2-5ae1-a1d9-4484dbc5b607'),
  ('a226a3bc-443c-5281-9923-7fc8045c3f66', 'onset'::public.enum_phoneme_position, 'c', array['00.02', '00.10']::text[], '86101f7b-5b80-5afe-9e8c-a7b03574420e'),
  ('86101f7b-5b80-5afe-9e8c-a7b03574420e', 'onset'::public.enum_phoneme_position, 'j', array['00.02', '00.10', '02.11']::text[], 'a226a3bc-443c-5281-9923-7fc8045c3f66'),
  ('57df3d0e-863c-58a1-9723-e6974b1b37eb', 'onset'::public.enum_phoneme_position, 'x', array['00.02', '00.11', '00.10']::text[], '57df3d0e-863c-58a1-9723-e6974b1b37eb'),
  ('31922a95-8ac4-59b8-85c5-f5902dbdab20', 'onset'::public.enum_phoneme_position, 'y', array['00.11', '02.11']::text[], '27a7f9cf-e73e-5be6-8ae1-c467e5e4f009'),
  ('e600616c-a83b-5ac1-b76d-f95dd1b8eac2', 'onset'::public.enum_phoneme_position, 'k', array['02.12']::text[], '8310d784-540e-5394-b7ef-2b8325cba025'),
  ('8310d784-540e-5394-b7ef-2b8325cba025', 'onset'::public.enum_phoneme_position, 'g', array['02.11', '02.12']::text[], 'e600616c-a83b-5ac1-b76d-f95dd1b8eac2'),
  ('1448a0d3-d487-587e-9e48-1db0e5831e60', 'onset'::public.enum_phoneme_position, 'h', array['00.11', '02.12']::text[], '1448a0d3-d487-587e-9e48-1db0e5831e60'),
  ('ab5798fa-eac3-5e0b-9025-ac6e3d0aaf2b', 'onset'::public.enum_phoneme_position, 'r', array['02.11']::text[], 'f29db189-0c67-5e6d-91be-d652294c90dd'),
  ('27a7f9cf-e73e-5be6-8ae1-c467e5e4f009', 'onset'::public.enum_phoneme_position, 'w', array['00.10', '02.12']::text[], '31922a95-8ac4-59b8-85c5-f5902dbdab20'),
  ('45b329bb-6fe2-58ca-8d02-1218f91e7786', 'onset'::public.enum_phoneme_position, 'n', array['00.02', '02.12']::text[], '6fdba142-80d4-54af-ad40-b4258e7e5693'),
  ('6fdba142-80d4-54af-ad40-b4258e7e5693', 'onset'::public.enum_phoneme_position, 'm', array['00.02', '00.10', '02.12']::text[], '45b329bb-6fe2-58ca-8d02-1218f91e7786'),
  ('f29db189-0c67-5e6d-91be-d652294c90dd', 'onset'::public.enum_phoneme_position, 'l', array['00.11']::text[], 'ab5798fa-eac3-5e0b-9025-ac6e3d0aaf2b'),
  ('95d1e24f-896d-5640-b25c-a5bb7d71622a', 'vowel'::public.enum_phoneme_position, 'i', array['01.11', '10.11', '12.11']::text[], '77cc4386-474d-548a-9c74-c308bb65c139'),
  ('9bc5337a-b86a-5272-a0cf-cf66dfe40a17', 'vowel'::public.enum_phoneme_position, 'e', array['01.11', '10.11', '21.11']::text[], '26041eea-0c4f-5b4e-8a3e-b7c331d23595'),
  ('f8c33a5b-3522-51b6-83f5-6d72378aac7d', 'vowel'::public.enum_phoneme_position, 'a', array['01.11', '10.11', '12.11', '21.11']::text[], 'f8c33a5b-3522-51b6-83f5-6d72378aac7d'),
  ('26041eea-0c4f-5b4e-8a3e-b7c331d23595', 'vowel'::public.enum_phoneme_position, 'o', array['01.11', '12.11', '21.11']::text[], '9bc5337a-b86a-5272-a0cf-cf66dfe40a17'),
  ('77cc4386-474d-548a-9c74-c308bb65c139', 'vowel'::public.enum_phoneme_position, 'u', array['10.11', '12.11', '21.11']::text[], '95d1e24f-896d-5640-b25c-a5bb7d71622a'),
  ('2a762eb0-1768-5f58-817f-12de1e3176b9', 'coda'::public.enum_phoneme_position, 'p', array['20.10']::text[], 'ede60617-114d-5531-8627-1bfccde441cf'),
  ('ede60617-114d-5531-8627-1bfccde441cf', 'coda'::public.enum_phoneme_position, 'b', array['20.10', '22.11']::text[], '2a762eb0-1768-5f58-817f-12de1e3176b9'),
  ('f1b9d4d8-442a-51fe-bc4d-4765e72b5649', 'coda'::public.enum_phoneme_position, 'f', array['20.10', '20.11']::text[], '15b179b1-9654-58d8-867a-b5b8658c2917'),
  ('15b179b1-9654-58d8-867a-b5b8658c2917', 'coda'::public.enum_phoneme_position, 'v', array['20.10', '20.11', '22.11']::text[], 'f1b9d4d8-442a-51fe-bc4d-4765e72b5649'),
  ('f94338d8-ccc7-59d6-a961-b9bb55097034', 'coda'::public.enum_phoneme_position, 't', array['20.22']::text[], '1ac08882-4a62-5026-8653-cd352e3062b8'),
  ('1ac08882-4a62-5026-8653-cd352e3062b8', 'coda'::public.enum_phoneme_position, 'd', array['20.22', '22.11']::text[], 'f94338d8-ccc7-59d6-a961-b9bb55097034'),
  ('67c89a62-204b-5ab3-b652-73ae6f61b63f', 'coda'::public.enum_phoneme_position, 's', array['20.22', '20.11']::text[], '09594d54-73ae-5312-ac64-e8840e86b29b'),
  ('09594d54-73ae-5312-ac64-e8840e86b29b', 'coda'::public.enum_phoneme_position, 'z', array['20.22', '20.11', '22.11']::text[], '67c89a62-204b-5ab3-b652-73ae6f61b63f'),
  ('5c4e6f4d-2ef0-59b2-94cd-133b0991caff', 'coda'::public.enum_phoneme_position, 'c', array['20.22', '20.10']::text[], 'fbfaf04e-b11f-57cd-9fc3-3ce97caa9eaf'),
  ('fbfaf04e-b11f-57cd-9fc3-3ce97caa9eaf', 'coda'::public.enum_phoneme_position, 'j', array['20.22', '20.10', '22.11']::text[], '5c4e6f4d-2ef0-59b2-94cd-133b0991caff'),
  ('4c3a3eef-99b6-5020-8281-e0a15c7f362b', 'coda'::public.enum_phoneme_position, 'x', array['20.22', '20.11', '20.10']::text[], '4c3a3eef-99b6-5020-8281-e0a15c7f362b'),
  ('9ca267de-67dc-5088-8a4f-ba4e5f42ebde', 'coda'::public.enum_phoneme_position, 'y', array['20.11', '22.11']::text[], '74838edf-2d13-5f63-b885-1c6d07cb2746'),
  ('20d74d5b-ab54-5c01-b690-1e6bb8c866f2', 'coda'::public.enum_phoneme_position, 'k', array['22.12']::text[], 'f3a76eb5-fd18-5fb6-998d-288800c5e806'),
  ('f3a76eb5-fd18-5fb6-998d-288800c5e806', 'coda'::public.enum_phoneme_position, 'g', array['22.11', '22.12']::text[], '20d74d5b-ab54-5c01-b690-1e6bb8c866f2'),
  ('70b4f6ad-a74b-53d1-8445-bca39a8b31c7', 'coda'::public.enum_phoneme_position, 'h', array['20.11', '22.12']::text[], '70b4f6ad-a74b-53d1-8445-bca39a8b31c7'),
  ('b5712f55-65f8-5c8d-959a-d5184a45ae09', 'coda'::public.enum_phoneme_position, 'r', array['22.11']::text[], '1c206ad2-f675-5b54-afd4-4358d4101f89'),
  ('74838edf-2d13-5f63-b885-1c6d07cb2746', 'coda'::public.enum_phoneme_position, 'w', array['20.10', '22.12']::text[], '9ca267de-67dc-5088-8a4f-ba4e5f42ebde'),
  ('493e0dc0-25eb-557c-974e-dad716d8348f', 'coda'::public.enum_phoneme_position, 'n', array['20.22', '22.12']::text[], 'd1e59a14-9b40-58e1-a28c-bb85ea207560'),
  ('d1e59a14-9b40-58e1-a28c-bb85ea207560', 'coda'::public.enum_phoneme_position, 'm', array['20.22', '20.10', '22.12']::text[], '493e0dc0-25eb-557c-974e-dad716d8348f'),
  ('1c206ad2-f675-5b54-afd4-4358d4101f89', 'coda'::public.enum_phoneme_position, 'l', array['20.11']::text[], 'b5712f55-65f8-5c8d-959a-d5184a45ae09');

insert into public.phoneme_sound_features (phoneme_id, sound_feature_id) values
  ('0d1b71ee-2546-54ac-a8a5-388ed4d0a12d', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('25a55907-588e-5e44-bb1e-79d285548640', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('25a55907-588e-5e44-bb1e-79d285548640', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('7a185202-2fbe-52b7-8302-80786a471bde', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('7a185202-2fbe-52b7-8302-80786a471bde', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('a232e2fd-e0f8-53fa-a387-9f107aeac6b0', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('a232e2fd-e0f8-53fa-a387-9f107aeac6b0', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('b5e3bb0c-5e0d-5959-949c-e3e7b52e9d36', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('b5e3bb0c-5e0d-5959-949c-e3e7b52e9d36', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('e837c6ff-e723-5c77-8b97-04add4e3ceab', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('fde0d445-e2a2-5ae1-a1d9-4484dbc5b607', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('fde0d445-e2a2-5ae1-a1d9-4484dbc5b607', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('fde0d445-e2a2-5ae1-a1d9-4484dbc5b607', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('906ca4de-c30b-5f48-824e-f635f9c58eee', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('a226a3bc-443c-5281-9923-7fc8045c3f66', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('a226a3bc-443c-5281-9923-7fc8045c3f66', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('86101f7b-5b80-5afe-9e8c-a7b03574420e', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('31922a95-8ac4-59b8-85c5-f5902dbdab20', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('31922a95-8ac4-59b8-85c5-f5902dbdab20', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('e600616c-a83b-5ac1-b76d-f95dd1b8eac2', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('8310d784-540e-5394-b7ef-2b8325cba025', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('1448a0d3-d487-587e-9e48-1db0e5831e60', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('ab5798fa-eac3-5e0b-9025-ac6e3d0aaf2b', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('27a7f9cf-e73e-5be6-8ae1-c467e5e4f009', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('27a7f9cf-e73e-5be6-8ae1-c467e5e4f009', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('27a7f9cf-e73e-5be6-8ae1-c467e5e4f009', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('45b329bb-6fe2-58ca-8d02-1218f91e7786', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('6fdba142-80d4-54af-ad40-b4258e7e5693', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('6fdba142-80d4-54af-ad40-b4258e7e5693', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('f29db189-0c67-5e6d-91be-d652294c90dd', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('f29db189-0c67-5e6d-91be-d652294c90dd', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('95d1e24f-896d-5640-b25c-a5bb7d71622a', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('9bc5337a-b86a-5272-a0cf-cf66dfe40a17', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('f8c33a5b-3522-51b6-83f5-6d72378aac7d', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('26041eea-0c4f-5b4e-8a3e-b7c331d23595', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('77cc4386-474d-548a-9c74-c308bb65c139', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('2a762eb0-1768-5f58-817f-12de1e3176b9', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('ede60617-114d-5531-8627-1bfccde441cf', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('ede60617-114d-5531-8627-1bfccde441cf', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('f1b9d4d8-442a-51fe-bc4d-4765e72b5649', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('f1b9d4d8-442a-51fe-bc4d-4765e72b5649', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('15b179b1-9654-58d8-867a-b5b8658c2917', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('15b179b1-9654-58d8-867a-b5b8658c2917', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('f94338d8-ccc7-59d6-a961-b9bb55097034', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('f94338d8-ccc7-59d6-a961-b9bb55097034', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('1ac08882-4a62-5026-8653-cd352e3062b8', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('67c89a62-204b-5ab3-b652-73ae6f61b63f', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('67c89a62-204b-5ab3-b652-73ae6f61b63f', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('67c89a62-204b-5ab3-b652-73ae6f61b63f', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('09594d54-73ae-5312-ac64-e8840e86b29b', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('5c4e6f4d-2ef0-59b2-94cd-133b0991caff', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('5c4e6f4d-2ef0-59b2-94cd-133b0991caff', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('fbfaf04e-b11f-57cd-9fc3-3ce97caa9eaf', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('9ca267de-67dc-5088-8a4f-ba4e5f42ebde', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('9ca267de-67dc-5088-8a4f-ba4e5f42ebde', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('20d74d5b-ab54-5c01-b690-1e6bb8c866f2', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('f3a76eb5-fd18-5fb6-998d-288800c5e806', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('70b4f6ad-a74b-53d1-8445-bca39a8b31c7', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('b5712f55-65f8-5c8d-959a-d5184a45ae09', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('74838edf-2d13-5f63-b885-1c6d07cb2746', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('74838edf-2d13-5f63-b885-1c6d07cb2746', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('74838edf-2d13-5f63-b885-1c6d07cb2746', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('493e0dc0-25eb-557c-974e-dad716d8348f', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('d1e59a14-9b40-58e1-a28c-bb85ea207560', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('d1e59a14-9b40-58e1-a28c-bb85ea207560', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('1c206ad2-f675-5b54-afd4-4358d4101f89', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('1c206ad2-f675-5b54-afd4-4358d4101f89', '8fa5993d-d556-5f13-b24c-b73766385cb9');

insert into public.categories (id, slug, name, type, shape, sort_order, description, expanded_md) values
  ('de115c58-c0ff-57ac-ac34-ac36689c94e7', 'case', 'case', 'function'::public.enum_category_type, 'VN'::public.enum_syllable_shape, 1, 'case, semantic roles (word-final VC on nouns)', 'word-final vc suffixes attached to nominal stems (`noun-op`) to declare their semantic or pragmatic role in the clause. because lexical roots have no inherent part of speech, closing a stem with a `c1.01` suffix is what turns it into a noun phrase and anchors it to the predicate.

the 26 cases divide into six functional groups:

- core arguments (fluid-s alignment): nominative (`:word[nominative case]{id="ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29"}`) for volitional agents and comparees, accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) for patients, themes, non-volitional stative or process subjects, and standards of comparison, experiencer (`:word[experiencer case]{id="d26c08a4-5d83-5749-8fad-738f47e47131"}`) for conscious perceivers and mental or sensory state holders, recipient (`:word[recipient case]{id="9c672140-eabf-543d-a2fd-e3819dcb379c"}`), beneficiary (`:word[beneficiary case]{id="cec7e794-9af5-54fe-b86c-3ff92d4d3d83"}`), and topic (`:word[topic case]{id="6ad2f309-eebf-5f8b-9145-ec3c1b94749c"}`).
- space, time, and path: locative (`:word[locative case]{id="e0389a5f-248b-5474-9079-7791c5e29b58"}`), ablative (`:word[ablative case]{id="2c3f7cad-9025-52b9-ba87-99c0483f0fdc"}`), allative (`:word[allative case]{id="fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7"}`), extent (`:word[extent case]{id="b07bbd8c-f53c-5f66-a105-19e39d7d99e0"}`), and perlative (`:word[perlative case]{id="722bb072-486b-5e80-b075-7cadcc3475e0"}`).
- manner, means, accompaniment, and resource: manner and similative (`:word[manner case]{id="d8307498-d388-576a-8855-b97e3f662141"}`), instrumental (`:word[instrumental case]{id="6bc72f46-f5b7-57b9-b748-794a5d858ac7"}`) for reusable tools, comitative (`:word[comitative case]{id="fb13ed87-f68c-540b-a883-cff9236da7cd"}`), abessive and exclusory (`:word[abessive case]{id="4bcfa034-ed4c-5dca-baee-13f4c18d9af4"}`), and consumptive (`:word[consumptive case]{id="546adef8-caa8-5ba4-b039-11d9b2c6b56d"}`) for depletable resources spent or traded away.
- reason and contingency quartet: causal (`:word[causal case]{id="1425458b-c575-53af-9a34-9e635b74ca73"}`), purposive (`:word[purposive case]{id="72887c7b-81b4-51fd-adaa-bb57e7148a5b"}`), conditional (`:word[conditional case]{id="30fba48e-f47d-5ca9-a133-9fd3d52004c9"}`), and concessive (`:word[concessive case]{id="51c40e09-0ec5-58ca-97a4-0a887257b949"}`). these pair directly with discourse pointers (`c1.07`) to replace nested subclauses.
- relational and framing roles: essive (`:word[essive case]{id="0fd2286b-9807-5c0a-a902-cbffea0643ae"}`), perspective (`:word[perspective case]{id="4b355768-f6b4-56d2-bd6b-5bf0f20980b3"}`), and substitutive (`:word[substitutive case]{id="21fa1e18-cfa2-5b3e-a005-69d99716c4f8"}`).
- discourse and speaker stance: vocative (`:word[vocative case]{id="0a8e3c90-7299-522e-b70c-589105be4abb"}`), affective (`:word[affective case]{id="c37053f7-8356-55ac-bcf0-738648207183"}`) for the speaker''s emotional attitude, and assessive (`:word[assessive case]{id="1ab4e85c-19e4-5fc7-b509-8f8bff3e6501"}`) for the speaker''s evaluative judgment.'),
  ('a6e4fe52-97c3-5eb8-b665-0db372ce71c3', 'valency', 'valency', 'function'::public.enum_category_type, 'VN'::public.enum_syllable_shape, 2, 'verb transitivity, voice (word-final VC on verbs)', 'word-final vc suffixes attached to predicate stems (`verb-op`) to turn any stem into a clause verb and specify how many core arguments it takes and how action flows between them.

rather than relying on a standalone copula, `c1.02` distinguishes intransitive processes (`:word[intransitive process]{id="a4e89650-71be-5162-b08c-9dbd23f74fd7"}`), intransitive states or classifications (`:word[intransitive state]{id="e3053c99-d6ae-5d0e-acf8-2e5ec9d0a901"}`), transitive or causative actions on an accusative object (`:word[transitive]{id="950429c8-83bd-518c-b8e1-01f8694b3f18"}`), and comparative predicates (`:word[comparative]{id="c344eda6-6c4c-57c9-8fdb-79a41cc69df5"}`), which pair an `:word[nominative case]{id="ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29"}` comparee against an `:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}` standard using a `c1.10` degree marker on the parameter stem. reflexive (`:word[reflexive]{id="6932a360-8b17-5711-b7e3-e3b0cdced7c0"}`) and reciprocal (`:word[reciprocal]{id="8b63dd14-df8d-5d07-8206-0a3a7109efb4"}`) voices handle self-directed and mutual actions.'),
  ('7eb6807c-8457-59d8-8d63-9768d6d427eb', 'tense-aspect', 'tense-aspect', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 3, 'temporal flow, tense, internal event structure (verb/clause suffix)', 'optional cv suffixes (`verb-op`, or stem-internal for compositional participles) that locate an event in time and describe its internal temporal shape.

the category combines two complementary temporal axes:

- tense (rank 1): past (`:word[past tense]{id="c35c8d82-a4b2-5c6b-8c0e-d4a9383dbb61"}`), present (`:word[present tense]{id="b5da1066-bb4e-57dc-b45d-089af2b28c80"}`), and future (`:word[future tense]{id="5ae1311c-cbcc-5f2a-93d0-be69eaee17f8"}`), anchoring the event relative to reference or speech time.
- aspect (rank 2): perfective (`:word[perfective aspect]{id="507425c5-f0f3-59a9-8968-c19148cd555e"}`) for bounded wholes, imperfective (`:word[imperfective aspect]{id="be2cad82-db66-5e02-a2b1-c58ef536bc6d"}`) for open-ended situations, progressive (`:word[progressive aspect]{id="fa18bd80-270e-5c94-ae23-2efd2d382770"}`) for actions actively underway at reference time, and habitual (`:word[habitual aspect]{id="f6a862d2-dbcb-5382-942c-fe364f658c74"}`) for regular routines.

unmarked clauses leave tense and aspect open to context.'),
  ('9651e096-112c-517e-b849-ac28fd84ab19', 'modality', 'modality', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 4, 'desire, ability, obligation, necessity (verb/clause suffix)', 'optional cv suffixes (`verb-op`, or stem-internal for compositional participles) expressing volition, capability, obligation, possibility, or hypothetical framing toward an event.

the nine modalities span three semantic domains:

- volition and dynamic capability: desire (`:word[desire modality]{id="916e2045-8082-543f-805c-ffe58cc3be81"}`) and ability (`:word[ability modality]{id="75ed0612-f3ca-5765-a240-5c3f23f41beb"}`).
- deontic force: necessity (`:word[necessity modality]{id="6353b1e2-3ac0-5f99-a458-42ccfb760e03"}`), social or moral obligation (`:word[obligation modality]{id="c579c1d6-57e6-52ca-b00e-e1178311a0d5"}`), advisability (`:word[advisability modality]{id="4e24092c-94d6-5cc2-a989-cf92e9be58de"}`), and permission (`:word[permission modality]{id="8faf6412-9beb-5b51-aa7c-6841d5c9c6ec"}`).
- epistemic and irrealis framing: prediction (`:word[prediction modality]{id="fa32797c-4011-5e13-8f70-536921778889"}`), possibility (`:word[possibility modality]{id="be7e9dc7-9e67-51d0-a48b-07609ecad74c"}`), and hypothetical or counterfactual (`:word[hypothetical modality]{id="a0387b29-ef1b-5194-a0b8-44a650b3b07d"}`).'),
  ('fd0a4e30-eb0c-53e6-9751-f80d914fba61', 'evidential', 'evidential', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 5, 'information source (verb/clause suffix)', 'optional cv suffixes (`verb-op`) declaring how the speaker knows the information asserted in the clause. unmarked clauses omit source specification.

the seven evidentials divide epistemic territory into three branches:

- firsthand knowledge: direct sensory observation (`:word[direct evidential]{id="196c2ebe-13c9-5fd5-bca1-f7a9a2ddaecf"}`) in the present or recent past, older or fallible personal memory (`:word[memory evidential]{id="f83264b0-b20b-5397-b00b-cbbd6ef0f3f9"}`), and experiential or lived-through internal knowledge (`:word[experiential evidential]{id="360247cd-ff55-5f7f-bd6d-cd50abc20568"}`).
- indirect knowledge: inference from observable clues (`:word[inferential evidential]{id="56f80a89-2e39-5e3a-8464-8bf7f363271a"}`) and tacit intuition or felt sense (`:word[intuitive evidential]{id="320529bc-f162-547c-92d1-993d49ff2102"}`).
- secondhand knowledge: informal spoken report or hearsay (`:word[reportative evidential]{id="09bdf654-4370-535f-ba98-7d95bf5b2011"}`) and trusted expertise, reputable sources, or established common knowledge (`:word[authoritative evidential]{id="7025ad42-372c-5bfd-9fd8-fcd7554f6a72"}`).

evidentials strictly encode information source; emotional reaction and evaluative skepticism are kept orthogonal in `c1.01` (`:word[affective case]{id="c37053f7-8356-55ac-bcf0-738648207183"}` affective and `:word[assessive case]{id="1ab4e85c-19e4-5fc7-b509-8f8bff3e6501"}` assessive).'),
  ('153731ff-9f08-5876-8612-506d317f30d6', 'mood', 'mood', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 6, 'speech acts, questions, commands, interactionals (clause/standalone)', 'cv markers that govern the illocutionary force of a clause or manage live conversational turn-taking. declarative statements are unmarked.

the eight elements split into two syntactic behaviors:

- clause-attaching speech acts: imperative and hortative (`:word[imperative mood]{id="9485e355-6c06-555a-a07b-b9fb5989833d"}`), prohibitive (`:word[prohibitive mood]{id="db70e476-62a6-5ec7-b4ce-e9d43c0c0ba1"}`), polar yes/no question (`:word[polar question]{id="cc21d97a-fc21-515b-bff3-4e589212ba9a"}`), and content question (`:word[content question]{id="de9f5bef-200f-517c-a060-7353525d5d19"}`, pairing with the interrogative pronoun `:word[interrogative pronoun]{id="d8132d31-3402-57ac-ab61-8e2b040ebbf8"}` in `c1.07`).
- standalone conversational interactionals: affirmative (`:word[affirmative]{id="71a267b9-f75b-5918-89eb-1c6dc1aeb266"}`), negative (`:word[negative]{id="1f094664-bc7e-5a43-8f52-4d0e340e4566"}`), social greeting or closing (`:word[greeting]{id="37923c1a-88c0-5390-8311-296d0812b1d5"}`), and compliant acceptance (`:word[compliant]{id="e39a76e6-7b68-54d2-93ef-ef32071e5cb2"}`).'),
  ('98532ef8-69f1-585d-b508-c0c024240a2f', 'reference', 'reference', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 7, 'pronouns, demonstratives, discourse pointers', 'cv nominal stems that track participants, anchor deixis, form questions, and link flat paratactic clauses without subclause nesting. because they function as nominal stems, they take `c1.01` case suffixes directly.

the ten reference words cover four functions:

- personal pronouns: clusivity-marking first person exclusive (`:word[1p exclusive]{id="d7adbb2d-022d-5a20-9530-b81803c69b8b"}`) and inclusive (`:word[1p inclusive]{id="8fb0cfb2-401c-57fb-b2a6-3620e09c432d"}`), second person (`:word[2p pronoun]{id="5c8a39e2-1b50-5ae9-9131-6e474c5aa737"}`), and proximate (`:word[3p proximate]{id="a7b7f864-3af4-56f3-a3c3-25e60a7b979e"}`) vs. obviate (`:word[3p obviate]{id="6368bead-bd9a-5144-8b40-8f11edfcf017"}`) third-person tracking.
- variable and generic pronouns: interrogative (`:word[interrogative pronoun]{id="d8132d31-3402-57ac-ab61-8e2b040ebbf8"}`) and indefinite (`:word[indefinite pronoun]{id="21b10ca2-1939-5276-ae53-c7f1389bdfa6"}`).
- deixis: a compositional demonstrative base (`:word[demonstrative]{id="b4c6a41e-2f64-59aa-bfc9-8ca3125758b4"}`) that combines with lexical roots for proximal, distal, person-anchored, or multi-dimensional pointing.
- discourse pointers: anaphoric (`:word[anaphoric pointer]{id="d45a5f51-47ed-54c2-910a-3add3294734e"}`) and cataphoric (`:word[cataphoric pointer]{id="4e39d713-e81d-5174-a2fe-e3bbb8e652ce"}`), which point to adjacent clauses and take `c1.01` cases to express complex inter-clausal relations.'),
  ('cae75120-ba87-5673-8a7e-3abc52baa84a', 'quantity', 'quantity', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 8, 'numerals (base-6) and grammatical quantifiers', 'cv numerals, quantifiers, and set-focus postfixes used for exact counting, mathematical expression, and scoping over sets. bare nouns carry general, number-neutral reference; `c1.08` markers attach only when count or set scope is needed.

the twelve elements cover three related systems:

- base-6 (senary) numerals: digits zero through five (`:word[zero]{id="f417f281-5ec7-57af-8ff0-bf062f97b183"}`, `:word[one]{id="75281e84-209a-5767-8135-0e0a94e0fe88"}`, `:word[two]{id="b11e0c41-399c-55f7-ba53-8349d69bffbf"}`, `:word[three]{id="90979007-f201-5b14-b78c-07e3e26a7285"}`, `:word[four]{id="ae5f203d-545b-5591-b9fd-904c15685499"}`, `:word[five]{id="dd442140-a533-579f-84fb-d5aae4ff6528"}`) and the positional base-6 multiplier operator (`:word[base six]{id="27bee5ac-84f2-59ee-aa9c-f0d649a8229c"}`, representing `*6^`).
- set quantifiers: existential (`:word[existential quantifier]{id="d9981e3e-2262-591f-a978-5839369b2373"}`), universal (`:word[universal quantifier]{id="ee15a8c3-88a3-5f2b-be5a-c5b60861e461"}`), and distributive (`:word[distributive quantifier]{id="b081d30f-d65f-540a-b9ef-37b75447c28a"}`).
- scalar and set focus: exclusive focus (`:word[exclusive quantifier]{id="ff854d75-d05a-556f-b16b-d7004a3e1125"}`, restricting to a sole referent) and additive focus (`g08.12`, adding a referent to an existing set or expectation).'),
  ('479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'connector', 'connector', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 9, 'word-building linkers and possessive infixes (2-place: X-op-Y)', 'binary cv infixes (`x-op-y`) placed between two stems to define how the right-hand stem (`y`) modifies, coordinates with, blends into, or possesses the left-hand head (`x`).

the eleven connectors divide into two groups:

- general compounding and coordination: the compound head-modifier divider (`:word[compound divider]{id="2b7df4b7-5383-5201-8ed9-0e29ea0133b4"}`), symmetric coordination (`:word[and]{id="75ce594c-6735-562b-af42-653084e4a17c"}`), symmetric concept blending (`:word[concept blend]{id="62e6ed0a-26d7-59db-8155-1259992f4395"}`), and the tail-specified general connector (`:word[grammar mark]{id="cee9a667-aee3-549b-b225-e7f403b7ba90"}`), whose exact relation is defined by a single lexical root immediately following it (such as boolean logical connectives).
- possessive infixes: alienable ownership (`:word[alienable possession]{id="d0a19e0e-9e6e-5596-9072-531ffbf3696e"}`), inalienable body-part, kinship, or inherent relation (`:word[inalienable possession]{id="fe6963b4-99e6-54fd-b61e-4dbefdfc8fba"}`), transient holding or use (`:word[transient possession]{id="7d6c351a-810b-5e15-854d-2e6098bc6b78"}`), social or contextual association (`:word[associative possession]{id="f331066d-47bd-5042-b427-c18a5e34e821"}`), abstract trait or state (`:word[abstract possession]{id="4ac1aa23-6a0c-5833-a4b8-92716bc822e3"}`), productive authorship (`:word[authorship possession]{id="b0c2e1fa-1711-514b-b699-2d8c829aee01"}`), and depictive or topic possession (`:word[depictive possession]{id="fe500088-5fab-5195-be24-e59e93c768aa"}`).'),
  ('fe688728-0d8d-56b4-837e-51dfc459862b', 'degree', 'degree', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 10, 'scale, grading, and polarity postfixes (1-place: X-op)', 'unary cv postfixes (`x-op`) attached inside stems to grade scalar dimensions or apply polarity and negation.

the nine elements form two symmetric subsystems:

- scalar grading: high (`:word[high degree]{id="dd43e401-77b2-5dd9-9b3b-b42786df66fd"}`), moderate (`:word[moderate degree]{id="b13a8935-0ebf-536f-86dd-7cea25781d61"}`), low (`:word[low degree]{id="61ebc707-384e-5eba-83aa-0903c99e4025"}`), zero or privative absence (`:word[absence]{id="5459a1d3-9abd-5eb7-bbbd-6bccd46e6822"}`), excessive threshold (`:word[excessive degree]{id="57153aaa-efac-574d-88cc-a6f37b31c145"}`), and insufficient threshold (`:word[insufficient degree]{id="db225c86-d1b6-56d0-a0c2-8f2003edc281"}`). this lets neutral dimension roots express poles symmetrically without lexical markedness, and powers comparative clauses when paired with `:word[comparative]{id="c344eda6-6c4c-57c9-8fdb-79a41cc69df5"}` (`c1.02`).
- polarity and negation: polar reversal or opposite (`:word[opposite]{id="7f1066d7-b776-59e3-bcc3-97d6aa8717d9"}`), neutral logical negation (`:word[negation]{id="d519a0df-f1fa-5961-8d91-2cecd239392a"}`), and alterity or other-than negation (`:word[other than]{id="c9fe203e-dab7-5e4c-9865-b9b4a0a12951"}`).'),
  ('e86b7462-be3e-537c-87e6-4b879db159c4', 'derivation', 'derivation', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 11, 'phase, configuration, participant, and framing postfixes (1-place: X-op)', 'unary cv postfixes (`x-op`) attached inside stems to shift an entity''s phase, configuration, participant focus, or metalinguistic framing.

the ten elements cover four derivational operations:

- phase and outcome: completive goal-reached outcome (`:word[completive]{id="8648f36b-3202-5122-bf12-7e0f0d614e33"}`), inceptive beginning or nascent stage (`:word[inceptive]{id="03b75936-fb03-568f-842f-9c77d896354d"}`), and terminative ending or residual stage (`:word[terminative]{id="52838ed1-75bc-5cad-b9ba-e90c82fc711b"}`).
- configuration: proximal portion or slice of a whole (`:word[portion]{id="a6275d2b-2a31-51d1-bdd2-7258d651b6b5"}`) and coalescent collective or unified group (`:word[coalescent]{id="ccdff185-68a2-5898-aeda-b905b489c25f"}`).
- participant conversion: converting a process stem to refer to its patient or target (`:word[process target]{id="6d55ff45-320b-5e4b-ac3a-5300e3ddb21e"}`) or its domain-neutral agent or doer (`:word[process agent]{id="68a85ba8-5e17-55d4-8426-bedc60553283"}`).
- framing and essence: proper name or loanword marker (`:word[name marker]{id="e3451ca9-a74b-5848-9ed2-6649f9fe1a3f"}`), representative essence for fictional, imagined, or depicted entities (`:word[representative]{id="cc219d4f-626c-5fa7-b7f3-c5ba9fc69566"}`), and explicit within-domain figurative metaphor (`:word[metaphor]{id="1ce33915-56e0-53f5-96a2-02e9560378bf"}`).'),
  ('f5b869b7-eab3-5f29-9989-bcada98696c8', 'domain', 'domain', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 12, 'the 8 ontological domain-shifting postfixes (1-place: X-op)', 'the eight unary cv postfixes (`x-op`) that shift a lexical stem out of its default home domain and into one of the eight ontological domains (`c2.01–c2.08`).

each suffix maps one-to-one onto a lexical domain: natural-world (`:word[natural-world domain]{id="af072054-7aa1-5fe9-9b7e-69df516c087a"}` -> `c2.01`), biology (`:word[biology domain]{id="12178cfa-ab18-5fbb-96aa-1fc8717d6915"}` -> `c2.02`), motion (`:word[motion domain]{id="59f9ccff-1b41-5c2b-aedf-2e24fb98f003"}` -> `c2.03`), artifact (`:word[artifact domain]{id="66f15166-d357-539c-8bf9-eec47d55c833"}` -> `c2.04`), sense (`:word[sense domain]{id="3af120a7-ad70-5973-9d28-3e266a911504"}` -> `c2.05`), mind (`:word[mind domain]{id="b0b46c8b-22cd-53a4-be2b-9b07f485d7f6"}` -> `c2.06`), society (`:word[society domain]{id="44cedc49-37b1-5182-b726-6b68f15cf861"}` -> `c2.07`), and form (`:word[form domain]{id="0ab585df-4795-595a-a4a2-a85e577d3a72"}` -> `c2.08`). attaching a domain postfix projects a root''s core image-schema into a new conceptual realm, acting as a systematic metaphor and derivation engine. domain postfixes are omitted when a root is used in its default domain.'),
  ('980089b2-0aa9-5c51-b47e-6c239a10a211', 'natural-world', 'natural-world', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 1, 'physical world, materials, elements, weather', 'lexical roots for the non-living physical world, raw materials, substances, chemical elements, states of matter, geological terrain, celestial bodies, and weather phenomena (for example: stone, water, fire, air, metal, clay, rain, wind, star). targeted by the matter domain postfix `:word[natural-world domain]{id="af072054-7aa1-5fe9-9b7e-69df516c087a"}` (`g12.01`).'),
  ('7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'biology', 'biology', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 2, 'living organisms, anatomy, bodily functions', 'lexical roots for living organisms, flora, fauna, fungi, anatomy, organic tissues, life stages, health, and involuntary or homeostatic bodily functions (for example: plant, animal, seed, skin, bone, heart, eat, sleep, grow, death). targeted by the biology domain postfix `:word[biology domain]{id="12178cfa-ab18-5fbb-96aa-1fc8717d6915"}` (`g12.02`).'),
  ('64f1f63c-144e-5e94-9417-b9c435026ab6', 'motion', 'motion', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 3, 'motion, mechanics, physical forces, actions', 'lexical roots for kinetic actions, locomotion, posture, mechanical forces, physical interactions, transformations, and the transfer of objects through space (for example: move, arrive, stay, push, cut, break, hold, give, take, open, finish). targeted by the motion domain postfix `:word[motion domain]{id="59f9ccff-1b41-5c2b-aedf-2e24fb98f003"}` (`g12.03`).'),
  ('1aa4401d-361b-571c-b364-e0065d72c52c', 'artifact', 'artifact', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 4, 'artifacts, tools, technology, built spaces', 'lexical roots for human-made objects, tools, vessels, clothing, shelter, built environments, prepared foods, media, currency, and technology (for example: tool, container, house, table, cloth, page, cord, bread, medicine, money). targeted by the artifact domain postfix `:word[artifact domain]{id="66f15166-d357-539c-8bf9-eec47d55c833"}` (`g12.04`).'),
  ('54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'sense', 'sense', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 5, 'perception, sensory qualities, textures, evaluation', 'lexical roots for sensory perception, physical qualities, colors, luminance, sound, taste, smell, tactile textures, thermal states, and aesthetic or functional evaluations (for example: see, hear, sound, color, cold, sweet, clean, strong, good, bad). targeted by the sense domain postfix `:word[sense domain]{id="3af120a7-ad70-5973-9d28-3e266a911504"}` (`g12.05`).'),
  ('77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'mind', 'mind', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 6, 'cognition, emotion, volition, internal states', 'lexical roots for cognition, emotion, mood, volition, memory, attention, imagination, beliefs, and internal psychological states (for example: feel, know, control, love, fear, play, sacred, think, decide, dream). targeted by the mind domain postfix `:word[mind domain]{id="b0b46c8b-22cd-53a4-be2b-9b07f485d7f6"}` (`g12.06`).'),
  ('420929a3-9b94-5457-8bcd-99366476c9e3', 'society', 'society', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 7, 'society, kinship, culture, communication, art', 'lexical roots for people, social roles, kinship, community, culture, communication, language, writing, art, custom, cooperation, conflict, and exchange (for example: person, parent, group, speak, name, symbol, custom, trade). targeted by the society domain postfix `:word[society domain]{id="44cedc49-37b1-5182-b726-6b68f15cf861"}` (`g12.07`).'),
  ('19d40ca2-e036-54bf-a56d-8bd1e8451774', 'form', 'form', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 8, 'space, geometry, time, quantity, abstract relations', 'lexical roots for space, geometry, dimensions, relative position, boundaries, time, cycles, quantity, order, systems, patterns, and abstract relations (for example: size, time, center, front, back, edge, top, bottom, round, block, same, different, number). targeted by the form domain postfix `:word[form domain]{id="0ab585df-4795-595a-a4a2-a85e577d3a72"}` (`g12.08`).');

insert into public.words (id, category_id, spelling, definition, expanded_md, origins, derivation, sort_order) values
  ('ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'es', array['nominative case', 'volitional agent', 'actor', 'comparee']::text[], 'volitional agent, actor, or comparee. marks the deliberate initiator of an action or the subject being evaluated in a comparison.

- **agent**: activated with transitive (`:word[transitive]{id="950429c8-83bd-518c-b8e1-01f8694b3f18"}`) verbs. marks the volitional doer acting upon an accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) object.
- **actor**: activated with intransitive process (`:word[intransitive process]{id="a4e89650-71be-5162-b08c-9dbd23f74fd7"}`) verbs. marks a volitional performer of a self-contained action (e.g. walking, running). contrasts with accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) for non-volitional processes and experiencer (`:word[experiencer case]{id="d26c08a4-5d83-5749-8fad-738f47e47131"}`) for involuntary sensations.
- **comparee**: activated with comparative (`:word[comparative]{id="c344eda6-6c4c-57c9-8fdb-79a41cc69df5"}`) verbs. marks the entity being measured against the accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) standard.', '3.1: ob', NULL, 1),
  ('f9905304-747b-54fd-9be4-998c378d7fa9', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'om', array['accusative case', 'patient', 'theme', 'transferred or perceived object', 'non-volitional stative/process subject', 'standard of comparison (''than'')']::text[], 'patient, theme, non-volitional intransitive subject, or standard of comparison. serves as the primary undergoer macro-role, with the verb determining the exact sub-meaning.

- **patient**: activated with transitive (`:word[transitive]{id="950429c8-83bd-518c-b8e1-01f8694b3f18"}`) action or change verbs. marks an entity physically impacted, altered, created, or destroyed.
- **theme.transferred**: activated with transfer, exchange, or communication verbs (e.g. give, send, buy, sell, trade). marks the item moved, conveyed, or targeted in the exchange, while the receiver takes recipient (`:word[recipient case]{id="9c672140-eabf-543d-a2fd-e3819dcb379c"}`).
- **theme.stimulus**: activated with sensory, emotional, or cognitive verbs paired with an experiencer (`:word[experiencer case]{id="d26c08a4-5d83-5749-8fad-738f47e47131"}`). marks the object perceived, felt toward, or thought of.
- **subject.stative**: activated with intransitive state (`:word[intransitive state]{id="e3053c99-d6ae-5d0e-acf8-2e5ec9d0a901"}`) verbs. marks the entity holding a quality, identity, or static condition.
- **subject.process**: activated with intransitive process (`:word[intransitive process]{id="a4e89650-71be-5162-b08c-9dbd23f74fd7"}`) verbs when the subject lacks volition. marks an entity passively undergoing a process or motion (e.g. a river flowing, ice melting, a person falling).
- **standard**: activated with comparative (`:word[comparative]{id="c344eda6-6c4c-57c9-8fdb-79a41cc69df5"}`) verbs. marks the benchmark (''than'' object) against which the nominative (`:word[nominative case]{id="ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29"}`) comparee is measured.
- **clause.object**: activated when attached to a discourse pointer (`this-after` or `that-before`) with a speech, perception, or cognition verb. embeds the referenced clause as the direct object.', '3.1: um', NULL, 2),
  ('d26c08a4-5d83-5749-8fad-738f47e47131', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'et', array['experiencer case', 'conscious perceiver', 'feeler', 'mental', 'emotional', 'or sensory state holder']::text[], 'conscious perceiver, feeler, or mental and sensory state holder.

- **perception**: activated with sensory verbs (e.g. see, hear, smell, feel) with an accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) stimulus. marks involuntary or receptive perception, contrasting with nominative (`:word[nominative case]{id="ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29"}`) for deliberate observation (e.g. looking at, listening to).
- **emotion**: activated with emotional or cognitive verbs (e.g. fear, love, enjoy, remember). marks the conscious feeler or thinker.
- **sensation**: activated with intransitive state (`:word[intransitive state]{id="e3053c99-d6ae-5d0e-acf8-2e5ec9d0a901"}`) or process (`:word[intransitive process]{id="a4e89650-71be-5162-b08c-9dbd23f74fd7"}`) verbs describing internal bodily or mental conditions (e.g. cold, tired, hungry). contrasts with accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) to distinguish felt experience (''i am cold'') from objective physical state (''the water is cold'').', '', NULL, 3),
  ('9c672140-eabf-543d-a2fd-e3819dcb379c', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'os', array['recipient case', 'dative', 'receiver of transfer or communication']::text[], 'dative receiver of transfer or communication.

- **transfer**: activated with physical transfer or transaction verbs (e.g. give, hand, send, sell). marks the animate or institutional party receiving the accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) theme.
- **communication**: activated with speech, signaling, or demonstration verbs (e.g. tell, ask, show). marks the addressee receiving the message or information.

contrasts with allative (`:word[allative case]{id="fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7"}`), which marks spatial endpoints or inanimate destinations rather than a receiving party.', '3.1: ip', NULL, 4),
  ('cec7e794-9af5-54fe-b86c-3ff92d4d3d83', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'on', array['beneficiary case', 'for the benefit of', 'beneficiary']::text[], 'marks a participant who benefits from the clause.

- **benefit**: activated with any action or state verb. marks the entity for whose advantage, well-being, or sake the event occurs (''for the benefit of'').
- **proxy**: activated with volitional action verbs when an agent acts on someone else''s behalf. contrasts with substitutive (`:word[substitutive case]{id="21fa1e18-cfa2-5b3e-a005-69d99716c4f8"}`), which emphasizes replacing someone rather than helping them.', '3.1: es', NULL, 5),
  ('6ad2f309-eebf-5f8b-9145-ec3c1b94749c', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ok', array['topic case', 'about', 'regarding', 'concerning', 'subject matter of discourse', 'thought', 'or media']::text[], 'aboutness or subject matter (''about, regarding, concerning'').

- **discourse**: activated with communication, media, or documentation verbs and nouns (e.g. talk, read, write, story). marks the subject matter being discussed or depicted.
- **cognition**: activated with mental verbs (e.g. think, wonder, worry, dream). marks the subject occupying the mind, especially when an accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) object is already present or no direct object is taken.

never used for physical containment (use locative `:word[locative case]{id="e0389a5f-248b-5474-9079-7791c5e29b58"}` or a compound) or transferred objects (use accusative `:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`).', '3.1: as', NULL, 6),
  ('e0389a5f-248b-5474-9079-7791c5e29b58', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'in', array['locative case', 'at', 'in', 'on', 'during', 'static location in space or time']::text[], 'static location in space or time (''at, in, on, during'').

- **spatial**: activated with place, surface, or container nouns. marks static physical position without motion toward or away.
- **temporal**: activated with time nouns (e.g. day, night, noon, winter). marks the point or window in time when the event occurs.
- **discourse.concurrent**: activated when attached to a discourse pointer (`that-before`). links two clauses as simultaneous (''meanwhile, at that same time'').', '3.1: un', NULL, 7),
  ('2c3f7cad-9025-52b9-ba87-99c0483f0fdc', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ac', array['ablative case', 'from', 'origin', 'source', 'since', 'starting point in space', 'time', 'or state']::text[], 'starting point in space, time, or state (''from, origin, source, since'').

- **spatial.origin**: activated with motion or transfer verbs with place nouns. marks the point of departure or physical source.
- **temporal.start**: activated with time nouns. marks the starting boundary in time (''since, starting from'').
- **state.origin**: activated with change or transformation verbs. marks the initial state or material from which something transforms.
- **discourse.sequence**: activated when attached to a discourse pointer (`that-before`). links two clauses sequentially (''after that, and then, since then'').', '3.1: on', NULL, 8),
  ('fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'an', array['allative case', 'to', 'toward', 'destination', 'until', 'into', 'endpoint in space', 'time', 'state', 'or exchange gain']::text[], 'endpoint in space, time, state, or exchange (''to, toward, destination, until, into'').

- **spatial.destination**: activated with motion or placement verbs with place nouns. marks the physical target or arrival point.
- **spatial.direction**: activated with orientation or aimed verbs (e.g. face, shout, swing). marks direction without implying physical arrival or impact.
- **temporal.end**: activated with time nouns. marks the ending boundary in time (''until, up to'').
- **state.result**: activated with change or transformation verbs (e.g. melt, freeze, turn). marks the resulting state or form (''into'').
- **exchange.gain**: activated with outgoing exchange verbs (e.g. sell, give, convert) where the accusative (`:word[accusative case]{id="f9905304-747b-54fd-9be4-998c378d7fa9"}`) is the item parted with. marks the money, item, or value gained in return (''sold for five coins'').
- **discourse.endpoint**: activated when attached to a discourse pointer (`that-before`). means ''until then, up to that point''.', '3.1: ec', NULL, 9),
  ('b07bbd8c-f53c-5f66-a105-19e39d7d99e0', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ik', array['extent case', 'over', 'for the span of', 'spatial extent or temporal duration']::text[], 'spatial extent or temporal duration (''over, across, for the span of'').

- **spatial**: activated with distance, length, or area nouns. marks the physical span covered by an action or state (e.g. walking five kilometers).
- **temporal**: activated with duration nouns (e.g. hours, years, a moment). marks how long an action or state continues.

contrasts with locative (`:word[locative case]{id="e0389a5f-248b-5474-9079-7791c5e29b58"}`), which locates an event at a point or frame rather than measuring its span.', '3.1: oc', NULL, 10),
  ('722bb072-486b-5e80-b075-7cadcc3475e0', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ut', array['perlative case', 'along', 'through', 'via', 'path or route traversed']::text[], 'path, route, or conduit traversed (''along, through, via'').

- **spatial.path**: activated with motion verbs with path, opening, or medium nouns (e.g. road, forest, tunnel, air). marks the route or medium moved through.
- **channel**: activated with communication or transfer verbs with conduit nouns (e.g. mail, radio, messenger). marks the channel through which something is sent.', '3.1: ig', NULL, 11),
  ('d8307498-d388-576a-8855-b97e3f662141', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'us', array['manner case', '-ly', 'in the way of', 'how an action is performed', 'like', 'resembling (similative)']::text[], 'how an action is performed, including similative resemblance (''-ly, in the way of, like, resembling'').

- **quality**: activated with quality, state, or abstract action nouns. modifies how the verb is carried out (e.g. quickly, gently, carefully).
- **similative**: activated with concrete entity, creature, or role nouns (e.g. deer, child, doctor). expresses analogy or likeness (''like a deer, in the manner of a doctor'').

contrasts with essive (`:word[essive case]{id="0fd2286b-9807-5c0a-a902-cbffea0643ae"}`), which marks actual held status rather than mere resemblance.', '3.1: ad', NULL, 12),
  ('6bc72f46-f5b7-57b9-b748-794a5d858ac7', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ur', array['instrumental case', 'using', 'by means of', 'with', 'reusable tool or instrument']::text[], 'reusable instrument, tool, or means (''using, by means of, with'').

- **tool**: activated with action verbs with concrete object nouns. marks a physical implement or device that is used without being consumed by the action.
- **means**: activated with action verbs with abstract method, skill, or language nouns. marks a non-depletable technique or medium.

contrasts with consumptive (`:word[consumptive case]{id="546adef8-caa8-5ba4-b039-11d9b2c6b56d"}`), which marks depletable fuel, ingredients, or resources used up during the action.', '3.1: en', NULL, 13),
  ('fb13ed87-f68c-540b-a883-cff9236da7cd', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'is', array['comitative case', 'accompanying', 'together with', 'companion', 'co-participant']::text[], 'companion or co-participant (''accompanying, together with'').

- **companion**: activated with animate nouns. marks someone participating alongside another argument in the clause.
- **accompaniment**: activated with inanimate nouns. marks an item carried, worn, or present alongside without serving as a tool (e.g. arriving with a bag, tea with milk).', '3.1: in', NULL, 14),
  ('4bcfa034-ed4c-5dca-baee-13f4c18d9af4', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'un', array['abessive case', 'without', 'lacking', 'absent', 'except for', 'excluding (exclusory)']::text[], 'absence, lack, or exclusion (''without, lacking, except for, excluding'').

- **absence**: activated with any verb and a missing participant, tool, or feature (''without a map, lacking salt'').
- **exclusory**: activated in clauses containing universal or group quantifiers (e.g. all, everyone, every day). marks the member excluded from the set (''except for sam, excluding sunday'').', '3.1: om', NULL, 15),
  ('546adef8-caa8-5ba4-b039-11d9b2c6b56d', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'af', array['consumptive case', 'consuming', 'expending', 'on', 'in exchange for', 'depletable resource used up', 'spent', 'or traded away']::text[], 'depletable resource used up, spent, or traded away (''consuming, expending, on, in exchange for''). strictly one-way; always marks what is surrendered or depleted.

- **fuel**: activated with machine, process, or biological verbs. marks power or fuel burned to run the action (''runs on gas, runs on three hours of sleep'').
- **material**: activated with crafting, cooking, or building verbs. marks raw ingredients or single-use supplies consumed into the result (''baked bread using flour, painted using two cans'').
- **expenditure**: activated with effortful verbs with time, energy, or life nouns. marks finite personal or collective resources spent (''wrote it spending two hours, won at the cost of ten lives'').
- **trade.away**: activated with incoming or symmetric exchange verbs (e.g. buy, take, rent, trade). marks the price or item surrendered in exchange (''bought bread for five coins'', ''traded a coat for a hat''). contrasts with allative (`:word[allative case]{id="fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7"}`), which marks the item gained when selling.
- **sustenance**: activated with survival or feeding verbs. marks what an organism lives on (''survives on leaves'').', '', NULL, 16),
  ('1425458b-c575-53af-9a34-9e635b74ca73', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ot', array['causal case', 'because of', 'caused by', 'therefore', 'realized cause or reason']::text[], 'realized cause or reason (''because of, caused by, therefore''). reason quartet 1/4.

- **cause**: activated with event, force, or state nouns. marks an actual, realized fact that brought about the clause.
- **reciprocity**: activated with social or legal response verbs (e.g. thank, reward, fine, punish). marks the prior deed that prompted the response (''thanked her for her help'').
- **discourse.consequence**: activated when attached to a discourse pointer (`that-before`). links clauses by cause and effect (''because of that, therefore, so'').', '3.1: an', NULL, 17),
  ('72887c7b-81b4-51fd-adaa-bb57e7148a5b', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ob', array['purposive case', 'for the goal of', 'in order to', 'intended future motive or goal']::text[], 'intended future motive or goal (''for the goal of, in order to''). reason quartet 2/4.

- **goal**: activated with volitional action verbs with target nouns. marks a desired, unrealized outcome motivating the action.
- **discourse.purpose**: activated when attached to a discourse pointer (`that-before` or `this-after`). links clauses by intention (''for that purpose, in order to'').

contrasts with causal (`:word[causal case]{id="1425458b-c575-53af-9a34-9e635b74ca73"}`), which marks a realized cause rather than an unrealized future goal.', '3.1: ap', NULL, 18),
  ('30fba48e-f47d-5ca9-a133-9fd3d52004c9', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'av', array['conditional case', 'given', 'in the event of', 'if', 'hypothetical condition']::text[], 'hypothetical or uncertain condition (''given, in the event of, if''). reason quartet 3/4.

- **condition**: activated with event or state nouns. marks a hypothetical circumstance under which the clause holds (''in case of rain, given enough time'').
- **discourse.condition**: activated when attached to a discourse pointer (`that-before` or `this-after`). links clauses conditionally (''if that is the case, then, on condition that'').', '', NULL, 19),
  ('51c40e09-0ec5-58ca-97a4-0a887257b949', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ib', array['concessive case', 'despite', 'in spite of', 'although', 'however', 'obstacle overcome']::text[], 'obstacle overcome or contrast (''despite, in spite of, although, however''). reason quartet 4/4.

- **obstacle**: activated with event, force, or state nouns. marks a real or hypothetical barrier that fails to block the clause (''despite the rain, in spite of fear'').
- **discourse.contrast**: activated when attached to a discourse pointer (`that-before`). links clauses by contrast (''however, but, despite that, nevertheless'').', '', NULL, 20),
  ('0fd2286b-9807-5c0a-a902-cbffea0643ae', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'oc', array['essive case', 'as', 'in the capacity of', 'role or status held']::text[], 'role, status, or capacity held during the clause (''as, in the capacity of'').

- **capacity**: activated with profession, role, or function nouns. marks an actual status or office held while performing the action (''works as a doctor, spoke as a leader'').
- **stage**: activated with life-stage or temporary identity nouns. marks the phase or status during which the clause holds (''as a child, while a student'').

contrasts with manner (`:word[manner case]{id="d8307498-d388-576a-8855-b97e3f662141"}`), which only expresses resemblance rather than actual status.', '', NULL, 21),
  ('4b355768-f6b4-56d2-bd6b-5bf0f20980b3', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ov', array['perspective case', 'according to', 'from the viewpoint of', 'as for', 'frame of reference or lens']::text[], 'frame of reference, viewpoint, or lens (''according to, from the viewpoint of, as for'').

- **viewpoint**: activated with animate or experiencer nouns. marks the person whose subjective judgment, standard, or perception frames the clause (''to me, according to sam'').
- **domain**: activated with abstract category or dimension nouns (e.g. cost, law, ethics, weather). narrows the scope or criterion being evaluated (''in terms of cost, as for weather'').', '', NULL, 22),
  ('21fa1e18-cfa2-5b3e-a005-69d99716c4f8', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'og', array['substitutive case', 'instead of', 'rather than', 'in place of', 'replaced entity or event']::text[], 'replaced entity or event (''instead of, rather than, in place of'').

- **replacement**: activated with any noun parallel to another participant in the clause. marks the entity bypassed or stood in for (''drank tea instead of coffee, went in place of alex'').
- **discourse.alternative**: activated when attached to a discourse pointer (`that-before`). links clauses as alternatives (''instead of that, rather than doing that'').', '', NULL, 23),
  ('0a8e3c90-7299-522e-b70c-589105be4abb', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'as', array['vocative case', 'direct addressee']::text[], 'direct addressee.

- **address**: activated with animate nouns, names, or titles. directly calls out or identifies the listener. frames the clause from the outside.', '3.1: al', NULL, 24),
  ('c37053f7-8356-55ac-bcf0-738648207183', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'uv', array['affective case', 'speaker''s emotional attitude or feeling toward clause']::text[], 'speaker''s emotional attitude toward the clause.

- **attitude**: activated with emotion or feeling nouns. expresses the speaker''s personal emotional reaction to the entire event (''sadly, thankfully, to my surprise''), independent of any participant''s feelings inside the clause. frames the clause from the outside.', '3.1: ug', NULL, 25),
  ('1ab4e85c-19e4-5fc7-b509-8f8bff3e6501', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'ic', array['assessive case', 'speaker''s evaluation', 'judgment', 'or assessment of clause']::text[], 'speaker''s intellectual evaluation or judgment of the clause.

- **evaluation**: activated with value, truth, or judgment nouns. expresses the speaker''s appraisal of the entire event (''fortunately, strangely, rightly, obviously''). frames the clause from the outside.', '3.1: iv', NULL, 26),
  ('a4e89650-71be-5162-b08c-9dbd23f74fd7', 'a6e4fe52-97c3-5eb8-b665-0db372ce71c3', 'uc', array['intransitive process', 'marks intransitive process verb (SV)']::text[], '', '3.1: vo', NULL, 1),
  ('e3053c99-d6ae-5d0e-acf8-2e5ec9d0a901', 'a6e4fe52-97c3-5eb8-b665-0db372ce71c3', 'id', array['intransitive state', 'marks intransitive state predicate (SV)']::text[], '', '3.1: vo', NULL, 2),
  ('950429c8-83bd-518c-b8e1-01f8694b3f18', 'a6e4fe52-97c3-5eb8-b665-0db372ce71c3', 'at', array['transitive', 'action on object (AVO)', 'marks causative or transitive action on accusative object']::text[], '', '3.1: do', NULL, 3),
  ('c344eda6-6c4c-57c9-8fdb-79a41cc69df5', 'a6e4fe52-97c3-5eb8-b665-0db372ce71c3', 'ak', array['comparative', 'compares comparee (-es) to standard (-om)', 'marks comparative predicate (e.g. [size]-la-ak = is bigger than)']::text[], '', '', NULL, 4),
  ('6932a360-8b17-5711-b7e3-e3b0cdced7c0', 'a6e4fe52-97c3-5eb8-b665-0db372ce71c3', 'ul', array['reflexive', 'acts on self', 'subject acts upon itself']::text[], '', '3.1: hi', NULL, 5),
  ('8b63dd14-df8d-5d07-8206-0a3a7109efb4', 'a6e4fe52-97c3-5eb8-b665-0db372ce71c3', 'uk', array['reciprocal', 'acts on each other', 'subjects act mutually upon one another']::text[], '', '3.1: ji', NULL, 6),
  ('c35c8d82-a4b2-5c6b-8c0e-d4a9383dbb61', '7eb6807c-8457-59d8-8d63-9768d6d427eb', 'gu', array['past tense', 'before reference or speech time']::text[], '', '3.1: ki', NULL, 1),
  ('b5da1066-bb4e-57dc-b45d-089af2b28c80', '7eb6807c-8457-59d8-8d63-9768d6d427eb', 'nu', array['present tense', 'at reference or speech time']::text[], '', '3.1: ra', NULL, 2),
  ('5ae1311c-cbcc-5f2a-93d0-be69eaee17f8', '7eb6807c-8457-59d8-8d63-9768d6d427eb', 'ye', array['future tense', 'after reference or speech time']::text[], '', '3.1: fa', NULL, 3),
  ('507425c5-f0f3-59a9-8968-c19148cd555e', '7eb6807c-8457-59d8-8d63-9768d6d427eb', 'fu', array['perfective aspect', 'completed whole', 'action viewed as a bounded or completed unit']::text[], '', '3.1: va', NULL, 4),
  ('be2cad82-db66-5e02-a2b1-c58ef536bc6d', '7eb6807c-8457-59d8-8d63-9768d6d427eb', 'wu', array['imperfective aspect', 'ongoing', 'open-ended', 'action lacking a defined endpoint']::text[], '', '3.1: mu', NULL, 5),
  ('fa18bd80-270e-5c94-ae23-2efd2d382770', '7eb6807c-8457-59d8-8d63-9768d6d427eb', 'ma', array['progressive aspect', 'actively in progress', 'action occurring right at reference time']::text[], '', '3.1: pe', NULL, 6),
  ('f6a862d2-dbcb-5382-942c-fe364f658c74', '7eb6807c-8457-59d8-8d63-9768d6d427eb', 'je', array['habitual aspect', 'regular routine', 'custom', 'action occurring regularly or habitually']::text[], '', '3.1: za', NULL, 7),
  ('916e2045-8082-543f-805c-ffe58cc3be81', '9651e096-112c-517e-b849-ac28fd84ab19', 'fe', array['desire modality', 'want to', 'wish', 'hope', 'volitional or optative desire']::text[], '', '3.1: fo', NULL, 1),
  ('75ed0612-f3ca-5765-a240-5c3f23f41beb', '9651e096-112c-517e-b849-ac28fd84ab19', 'di', array['ability modality', 'can', 'able to', 'capability or skill']::text[], '', '3.1: yu', NULL, 2),
  ('6353b1e2-3ac0-5f99-a458-42ccfb760e03', '9651e096-112c-517e-b849-ac28fd84ab19', 'wo', array['necessity modality', 'must', 'need to', 'essential requirement']::text[], '', '3.1: fi', NULL, 3),
  ('c579c1d6-57e6-52ca-b00e-e1178311a0d5', '9651e096-112c-517e-b849-ac28fd84ab19', 'bo', array['obligation modality', 'ought to', 'supposed to', 'social or moral expectation or duty']::text[], '', '3.1: zi', NULL, 4),
  ('4e24092c-94d6-5cc2-a989-cf92e9be58de', '9651e096-112c-517e-b849-ac28fd84ab19', 'se', array['advisability modality', 'should', 'beneficial to', 'recommended or wise course']::text[], '', '3.1: yo', NULL, 5),
  ('8faf6412-9beb-5b51-aa7c-6841d5c9c6ec', '9651e096-112c-517e-b849-ac28fd84ab19', 'da', array['permission modality', 'may', 'allowed to', 'social or deontic permission']::text[], '', '3.1: ri', NULL, 6),
  ('fa32797c-4011-5e13-8f70-536921778889', '9651e096-112c-517e-b849-ac28fd84ab19', 'li', array['prediction modality', 'will', 'expected or predicted occurrence']::text[], '', '3.1: na', NULL, 7),
  ('be7e9dc7-9e67-51d0-a48b-07609ecad74c', '9651e096-112c-517e-b849-ac28fd84ab19', 'ni', array['possibility modality', 'might', 'may', 'possible', 'epistemic possibility']::text[], '', '3.1: su', NULL, 8),
  ('a0387b29-ef1b-5194-a0b8-44a650b3b07d', '9651e096-112c-517e-b849-ac28fd84ab19', 'na', array['hypothetical modality', 'suppose', 'would', 'counterfactual or hypothetical verb frame']::text[], '', '3.1: ja', NULL, 9),
  ('196c2ebe-13c9-5fd5-bca1-f7a9a2ddaecf', 'fd0a4e30-eb0c-53e6-9751-f80d914fba61', 'ta', array['direct evidential', 'witnessed', 'known via clear firsthand sensory observation (present or recent past)']::text[], '', '3.1: ze', NULL, 1),
  ('f83264b0-b20b-5397-b00b-cbbd6ef0f3f9', 'fd0a4e30-eb0c-53e6-9751-f80d914fba61', 'ha', array['memory evidential', 'remembered', 'recalled', 'known from older or less vivid personal memory']::text[], '', '3.1: ho', NULL, 2),
  ('360247cd-ff55-5f7f-bd6d-cd50abc20568', 'fd0a4e30-eb0c-53e6-9751-f80d914fba61', 'su', array['experiential evidential', 'lived', 'felt internally', 'known through active personal participation or internal bodily/emotional experience']::text[], '', '', NULL, 3),
  ('56f80a89-2e39-5e3a-8464-8bf7f363271a', 'fd0a4e30-eb0c-53e6-9751-f80d914fba61', 'ci', array['inferential evidential', 'inferred', 'known by deducing from observable clues', 'evidence', 'or results']::text[], '', '3.1: cu', NULL, 4),
  ('320529bc-f162-547c-92d1-993d49ff2102', 'fd0a4e30-eb0c-53e6-9751-f80d914fba61', 'sa', array['intuitive evidential', 'hunch', 'felt sense', 'known via intuition or tacit pattern recognition']::text[], '', '3.1: ke', NULL, 5),
  ('09bdf654-4370-535f-ba98-7d95bf5b2011', 'fd0a4e30-eb0c-53e6-9751-f80d914fba61', 'jo', array['reportative evidential', 'hearsay', 'told', 'known via others'' speech or informal reports']::text[], '', '3.1: ta', NULL, 6),
  ('7025ad42-372c-5bfd-9fd8-fcd7554f6a72', 'fd0a4e30-eb0c-53e6-9751-f80d914fba61', 'yo', array['authoritative evidential', 'established', 'known from trusted expertise', 'reputable sources', 'or established common knowledge']::text[], '', '3.1: sa', NULL, 7),
  ('9485e355-6c06-555a-a07b-b9fb5989833d', '153731ff-9f08-5876-8612-506d317f30d6', 'zi', array['imperative mood', 'command', 'request', 'let''s', 'directs listener to act']::text[], '', '3.1: me', NULL, 1),
  ('db70e476-62a6-5ec7-b4ce-e9d43c0c0ba1', '153731ff-9f08-5876-8612-506d317f30d6', 'du', array['prohibitive mood', 'negative imperative', 'don''t', 'directs listener not to act']::text[], '', '3.1: bi', NULL, 2),
  ('cc21d97a-fc21-515b-bff3-4e589212ba9a', '153731ff-9f08-5876-8612-506d317f30d6', 'le', array['polar question', 'yes/no question', 'asks for confirmation or tentative request']::text[], '', '3.1: ca', NULL, 3),
  ('de9f5bef-200f-517c-a060-7353525d5d19', '153731ff-9f08-5876-8612-506d317f30d6', 'zo', array['content question', 'asks for information', 'pairs with interrogative pronoun wa (g07.06)']::text[], '', '3.1: zu', NULL, 4),
  ('71a267b9-f75b-5918-89eb-1c6dc1aeb266', '153731ff-9f08-5876-8612-506d317f30d6', 'ji', array['affirmative', 'yes', 'agreed', 'true', 'affirmative answer or interactional']::text[], '', '3.1: si / re', NULL, 5),
  ('1f094664-bc7e-5a43-8f52-4d0e340e4566', '153731ff-9f08-5876-8612-506d317f30d6', 'pu', array['negative', 'no', 'disagreed', 'negative answer or interactional']::text[], '', '3.1: ko / mi', NULL, 6),
  ('37923c1a-88c0-5390-8311-296d0812b1d5', '153731ff-9f08-5876-8612-506d317f30d6', 'ki', array['greeting', 'hello', 'goodbye', 'social opening or closing']::text[], '', '3.1: po', NULL, 7),
  ('e39a76e6-7b68-54d2-93ef-ef32071e5cb2', '153731ff-9f08-5876-8612-506d317f30d6', 'to', array['compliant', 'okay', 'will do', 'gladly', 'accepts a request or command']::text[], '', '3.1: ge', NULL, 8),
  ('d7adbb2d-022d-5a20-9530-b81803c69b8b', '98532ef8-69f1-585d-b508-c0c024240a2f', 'mi', array['1p exclusive', '1st person exclusive pronoun (i', 'me', 'we excl.)', 'speaker(s) excluding addressee']::text[], '', '3.1: fu', NULL, 1),
  ('8fb0cfb2-401c-57fb-b2a6-3620e09c432d', '98532ef8-69f1-585d-b508-c0c024240a2f', 'ze', array['1p inclusive', '1st person inclusive pronoun (we', 'us incl.)', 'speaker(s) including addressee']::text[], '', '3.1: yi', NULL, 2),
  ('5c8a39e2-1b50-5ae9-9131-6e474c5aa737', '98532ef8-69f1-585d-b508-c0c024240a2f', 'yu', array['2p pronoun', '2nd person pronoun (you)', 'addressee(s)']::text[], '', '3.1: li', NULL, 3),
  ('a7b7f864-3af4-56f3-a3c3-25e60a7b979e', '98532ef8-69f1-585d-b508-c0c024240a2f', 'ke', array['3p proximate', '3rd person proximate pronoun (he', 'she', 'they', 'it)', '3rd person closest to speaker''s point of view or default (in contrast with obviate)']::text[], '', '3.1: so, bu', NULL, 4),
  ('6368bead-bd9a-5144-8b40-8f11edfcf017', '98532ef8-69f1-585d-b508-c0c024240a2f', 'mo', array['3p obviate', '3rd person obviate pronoun', 'secondary or further-removed third-person participant']::text[], '', '', NULL, 5),
  ('d8132d31-3402-57ac-ab61-8e2b040ebbf8', '98532ef8-69f1-585d-b508-c0c024240a2f', 'wa', array['interrogative pronoun', 'what', 'who', 'which', 'question variable']::text[], '', '3.1: ka', NULL, 6),
  ('21b10ca2-1939-5276-ae53-c7f1389bdfa6', '98532ef8-69f1-585d-b508-c0c024240a2f', 'va', array['indefinite pronoun', 'one', 'someone', 'people', 'generic person']::text[], '', '3.1: co', NULL, 7),
  ('b4c6a41e-2f64-59aa-bfc9-8ca3125758b4', '98532ef8-69f1-585d-b508-c0c024240a2f', 'lo', array['demonstrative', 'this', 'that', 'composes with lexical words for speaker-anchored (proximal/distal)', 'person-anchored', 'or multi-dimensional demonstratives']::text[], '', '3.1: wi', NULL, 8),
  ('d45a5f51-47ed-54c2-910a-3add3294734e', '98532ef8-69f1-585d-b508-c0c024240a2f', 'ju', array['anaphoric pointer', 'that prior statement or referent', 'points back to preceding sentence or clause']::text[], '', '', NULL, 9),
  ('4e39d713-e81d-5174-a2fe-e3bbb8e652ce', '98532ef8-69f1-585d-b508-c0c024240a2f', 'mu', array['cataphoric pointer', 'this next statement or referent', 'points forward to following sentence or clause']::text[], '', '', NULL, 10),
  ('f417f281-5ec7-57af-8ff0-bf062f97b183', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'pa', array['zero', 'number 0']::text[], '', '3.0: pa', NULL, 1),
  ('75281e84-209a-5767-8135-0e0a94e0fe88', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'we', array['one', 'number 1']::text[], '', '3.0: we', NULL, 2),
  ('b11e0c41-399c-55f7-ba53-8349d69bffbf', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'tu', array['two', 'number 2']::text[], '', '3.0: tu', NULL, 3),
  ('90979007-f201-5b14-b78c-07e3e26a7285', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'gi', array['three', 'number 3']::text[], '', '3.0: gi', NULL, 4),
  ('ae5f203d-545b-5591-b9fd-904c15685499', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'so', array['four', 'number 4']::text[], '', '3.0: so', NULL, 5),
  ('dd442140-a533-579f-84fb-d5aae4ff6528', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'lu', array['five', 'number 5']::text[], '', '3.0: lu', NULL, 6),
  ('27bee5ac-84f2-59ee-aa9c-f0d649a8229c', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'fi', array['base six', 'number operator base *6^']::text[], '', '3.0: ha', NULL, 7),
  ('d9981e3e-2262-591f-a978-5839369b2373', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'cu', array['existential quantifier', 'some', 'certain', 'non-specific subset']::text[], '', '3.1: di', NULL, 8),
  ('ee15a8c3-88a3-5f2b-be5a-c5b60861e461', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'ce', array['universal quantifier', 'all', 'every', 'each', 'entirety of set']::text[], '', '3.1: we', NULL, 9),
  ('b081d30f-d65f-540a-b9ef-37b75447c28a', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'ru', array['distributive quantifier', 'per', 'apiece', 'for each', 'distributes across items']::text[], '', '3.1: ha', NULL, 10),
  ('ff854d75-d05a-556f-b16b-d7004a3e1125', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'ca', array['exclusive quantifier', 'only', 'just', 'solely', 'restricts to sole referent']::text[], '', '3.1: lu', NULL, 11),
  ('b7993c9e-a0c6-5a5b-a3bb-80ab7d48978a', 'cae75120-ba87-5673-8a7e-3abc52baa84a', 'za', array['additive focus', 'also', 'too', 'even', 'adds referent to an existing set or scalar expectation (counterpart to g08.11)']::text[], '', '', NULL, 12),
  ('2b7df4b7-5383-5201-8ed9-0e29ea0133b4', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'pi', array['compound divider', 'pi divider of general compound', 'links head (left) to modifier group (right)', '2-place infix']::text[], '', '3.1: mo', NULL, 1),
  ('75ce594c-6735-562b-af42-653084e4a17c', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'ge', array['and', 'general coordinate insertion between two subjects or terms']::text[], '', '', NULL, 2),
  ('62e6ed0a-26d7-59db-8155-1259992f4395', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 've', array['concept blend', 'merges two semantic clouds symmetrically', '2-place infix']::text[], '', '3.1: zo', NULL, 3),
  ('cee9a667-aee3-549b-b225-e7f403b7ba90', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'bi', array['grammar mark', 'marks a grammatical word that has its nature defined by the root word immediately following it', 'used with logical connectives']::text[], '', '', NULL, 4),
  ('d0a19e0e-9e6e-5596-9072-531ffbf3696e', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'ri', array['alienable possession', 'head (left) is owned or acquired by right', '2-place infix']::text[], '', '3.1: gu', NULL, 5),
  ('fe6963b4-99e6-54fd-b61e-4dbefdfc8fba', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'hu', array['inalienable possession', 'head (left) is body part', 'kin', 'or inherent part of right', '2-place infix']::text[], '', '3.1: fe', NULL, 6),
  ('7d6c351a-810b-5e15-854d-2e6098bc6b78', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'po', array['transient possession', 'head (left) is currently held or used by right', '2-place infix']::text[], '', '3.1: pa', NULL, 7),
  ('f331066d-47bd-5042-b427-c18a5e34e821', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'vi', array['associative possession', 'head (left) is socially or contextually affiliated with right', '2-place infix']::text[], '', '3.1: hu', NULL, 8),
  ('4ac1aa23-6a0c-5833-a4b8-92716bc822e3', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'hi', array['abstract possession', 'head (left) is abstract trait', 'thought', 'or state of right', '2-place infix']::text[], '', '3.1: tu', NULL, 9),
  ('b0c2e1fa-1711-514b-b699-2d8c829aee01', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'ba', array['authorship possession', 'productive possession', 'head (left) is created or authored by right']::text[], '', '', NULL, 10),
  ('fe500088-5fab-5195-be24-e59e93c768aa', '479966d0-a4ab-5ff7-9e90-ff543ce45b5d', 'he', array['depictive possession', 'topic possession', 'head (left) is a depiction of right', 'or right is the topic of left (e.g. [story]-he-[the noble peasant])']::text[], '', '', NULL, 11),
  ('dd43e401-77b2-5dd9-9b3b-b42786df66fd', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'la', array['high degree', 'very', 'more', 'augment', 'high pole on scales (or ''more'' with comparative valency g02.04)']::text[], '', '3.1: jo', NULL, 1),
  ('b13a8935-0ebf-536f-86dd-7cea25781d61', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'ja', array['moderate degree', 'medium', 'average', 'equal', 'middle point on scales (or ''as/equal'' with comparative valency g02.04)']::text[], '', '3.1: tav', NULL, 2),
  ('61ebc707-384e-5eba-83aa-0903c99e4025', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'ti', array['low degree', 'little', 'less', 'diminish', 'low pole on scales (or ''less'' with comparative valency g02.04)']::text[], '', '3.1: vi', NULL, 3),
  ('5459a1d3-9abd-5eb7-bbbd-6bccd46e6822', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'wi', array['absence', '-less', 'without', 'zero degree', 'privative state (e.g. joyless', 'moistureless)']::text[], '', '3.1: se', NULL, 4),
  ('57153aaa-efac-574d-88cc-a6f37b31c145', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'go', array['excessive degree', 'too much', 'over-', 'beyond desirable or functional threshold']::text[], '', '3.1: zev', NULL, 5),
  ('db225c86-d1b6-56d0-a0c2-8f2003edc281', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'co', array['insufficient degree', 'too little', 'under-', 'lacking', 'below desirable or functional threshold (counterpart to g10.05)']::text[], '', '', NULL, 6),
  ('7f1066d7-b776-59e3-bcc3-97d6aa8717d9', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'si', array['opposite', 'inverse', 'un-', 'counter-', 'anti-', 'polar reversal (e.g. unhappy', 'unsatisfactory)']::text[], '', '3.1: je', NULL, 7),
  ('d519a0df-f1fa-5961-8d91-2cecd239392a', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'te', array['negation', 'not', 'non-', 'logical negation (e.g. not happy)']::text[], '', '3.1: ma', NULL, 8),
  ('c9fe203e-dab7-5e4c-9865-b9b4a0a12951', 'fe688728-0d8d-56b4-837e-51dfc459862b', 'ho', array['other than', 'alterity negation', 'non-x (e.g. human -> non-human', 'self -> other)']::text[], '', '', NULL, 9),
  ('8648f36b-3202-5122-bf12-7e0f0d614e33', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'do', array['completive', 'completive version', 'goal-reached outcome (e.g. search -> find)']::text[], '', '', NULL, 1),
  ('03b75936-fb03-568f-842f-9c77d896354d', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'vu', array['inceptive', 'inceptive extension', 'beginning or nascent stage (e.g. fire -> spark)']::text[], '', '', NULL, 2),
  ('52838ed1-75bc-5cad-b9ba-e90c82fc711b', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'de', array['terminative', 'terminative extension', 'ending or residual stage (e.g. fire -> embers)']::text[], '', '', NULL, 3),
  ('a6275d2b-2a31-51d1-bdd2-7258d651b6b5', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'bu', array['portion', 'proximal extension', 'part or slice of a whole (e.g. loaf of bread -> slice of bread)']::text[], '', '', NULL, 4),
  ('ccdff185-68a2-5898-aeda-b905b489c25f', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'yi', array['coalescent', 'coalescent affiliation', 'unified collective or group (e.g. tree -> forest)']::text[], '', '', NULL, 5),
  ('6d55ff45-320b-5e4b-ac3a-5300e3ddb21e', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'vo', array['process target', 'participant conversion to target or patient of process (e.g. love -> beloved)']::text[], '', '', NULL, 6),
  ('68a85ba8-5e17-55d4-8426-bedc60553283', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'be', array['process agent', 'participant conversion to agent or doer of process (e.g. love -> lover)']::text[], '', '', NULL, 7),
  ('e3451ca9-a74b-5848-9ed2-6649f9fe1a3f', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'ya', array['name marker', 'proper name marker', 'marks preceding stem as a proper name or loanword']::text[], '', '3.1: ti', NULL, 8),
  ('cc219d4f-626c-5fa7-b7f3-c5ba9fc69566', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'ra', array['representative', 'representative essence', 'imagined', 'fictional', 'or depicted entity or event (e.g. died-ra = died onstage or in a game; monster-ra = imagined or dream monster)']::text[], '', '', NULL, 9),
  ('1ce33915-56e0-53f5-96a2-02e9560378bf', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'ko', array['metaphor', 'explicit figurative or metaphorical usage (e.g. died-ko = exhausted or humiliated; monster-ko = horrible person ''you monster'')']::text[], '', '', NULL, 10),
  ('6e910455-864a-59b2-9ad2-d2bc3888c37a', 'e86b7462-be3e-537c-87e6-4b879db159c4', 'ne', array['clause head', 'marks the main head of the clause. used with linked clauses. the head of the framed clause takes on a role in the main clause.']::text[], '', '', NULL, 11),
  ('af072054-7aa1-5fe9-9b7e-69df516c087a', 'f5b869b7-eab3-5f29-9989-bcada98696c8', 'zu', array['natural-world domain', 'shifts stem to c2.01 (substance', 'natural phenomenon', 'raw material)', '1-place postfix']::text[], '', '3.0: mo', NULL, 1),
  ('12178cfa-ab18-5fbb-96aa-1fc8717d6915', 'f5b869b7-eab3-5f29-9989-bcada98696c8', 'no', array['biology domain', 'shifts stem to c2.02 (living organism', 'body part', 'organic process)', '1-place postfix']::text[], '', '3.0: gi', NULL, 2),
  ('59f9ccff-1b41-5c2b-aedf-2e24fb98f003', 'f5b869b7-eab3-5f29-9989-bcada98696c8', 're', array['motion domain', 'shifts stem to c2.03 (kinetic action', 'physical force', 'mechanical movement)', '1-place postfix']::text[], '', '', NULL, 3),
  ('66f15166-d357-539c-8bf9-eec47d55c833', 'f5b869b7-eab3-5f29-9989-bcada98696c8', 'ro', array['artifact domain', 'shifts stem to c2.04 (human-made tool', 'vessel', 'shelter', 'technology)', '1-place postfix']::text[], '', '3.0: ta', NULL, 4),
  ('3af120a7-ad70-5973-9d28-3e266a911504', 'f5b869b7-eab3-5f29-9989-bcada98696c8', 'ku', array['sense domain', 'shifts stem to c2.05 (sensory quality', 'texture', 'perceptible state)', '1-place postfix']::text[], '', '3.0: na', NULL, 5),
  ('b0b46c8b-22cd-53a4-be2b-9b07f485d7f6', 'f5b869b7-eab3-5f29-9989-bcada98696c8', 'me', array['mind domain', 'shifts stem to c2.06 (cognition', 'emotion', 'volition', 'internal state)', '1-place postfix']::text[], '', '3.0: bi', NULL, 6),
  ('44cedc49-37b1-5182-b726-6b68f15cf861', 'f5b869b7-eab3-5f29-9989-bcada98696c8', 'ga', array['society domain', 'shifts stem to c2.07 (person/role', 'social relationship', 'cultural practice)', '1-place postfix']::text[], '', '3.0: lu', NULL, 7),
  ('0ab585df-4795-595a-a4a2-a85e577d3a72', 'f5b869b7-eab3-5f29-9989-bcada98696c8', 'pe', array['form domain', 'shifts stem to c2.08 (spatial/temporal relation', 'geometry', 'abstract system)', '1-place postfix']::text[], '', '3.0: re', NULL, 8),
  ('6ed0fbf4-57a6-54e5-8295-6fd8e9f72717', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'roc', array['thing', 'phenomenon', 'object', 'matter', 'substance']::text[], '', 'tp: ijo; 3.0: lus', NULL, 1),
  ('cfa2b122-6fe1-5b90-9242-2a9454fe8ca7', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'nom', array['water', 'liquid', 'fluid', 'wet substance', 'beverage']::text[], '', 'tp: telo; 3.0: fip', NULL, 2),
  ('85aafc9c-e601-5d5d-a49d-9eed4d84b07e', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'wur', array['rock', 'stone', 'metal', 'hard mineral', 'solid object']::text[], '', 'tp: kiwen; 3.0: pep', NULL, 3),
  ('e9f3d82d-fbdc-5045-bd6b-691f03daba85', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'mon', array['clay', 'dough', 'paste', 'powder', 'semi-solid', 'clinging form']::text[], '', 'tp: ko; 3.0: ned', NULL, 4),
  ('d9988f12-97bd-5e18-af4f-f04da7c41585', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'nuv', array['air', 'wind', 'gas', 'atmosphere', 'invisible agent', 'spirit']::text[], '', 'tp: kon; 3.0: lun/gol', NULL, 5),
  ('773a76e0-aa6d-5ed2-96bc-68d05476fc1b', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'yiv', array['fire', 'heat source', 'chemical reaction', 'cooking element']::text[], '', 'tp: seli; 3.0: rag/pan', NULL, 6),
  ('ddf6420d-6502-5335-af31-0deb21b607e2', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'sam', array['earth', 'land', 'soil', 'ground', 'world', 'territory', 'outdoors']::text[], '', 'tp: ma; 3.0: gad', NULL, 7),
  ('f78b8a49-696f-5d71-9764-59939eb41ab5', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'yaf', array['sun', 'light', 'brightness', 'glow', 'radiance', 'light source']::text[], '', 'tp: suno; 3.0: lab/dal', NULL, 8),
  ('cce005b1-817f-5bab-b6c6-1a7765ad8cef', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'wat', array['bump', 'hill', 'mountain', 'protuberance', 'nose', 'button']::text[], '', 'tp: nena; 3.0: meg', NULL, 9),
  ('6367a1c8-f0b8-5b8c-b6a6-c3f6f4398abf', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'ruv', array['hole', 'pit', 'cave', 'doorway', 'window', 'orifice', 'loop']::text[], '', 'tp: lupa; 3.0: fuv', NULL, 10),
  ('abe8b418-79bb-55ab-9bc4-d01d32c4c659', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'yok', array['grain', 'cereal', 'bread', 'pasta', 'rice', 'staple food']::text[], '', 'tp: pan; 3.0: yav', NULL, 11),
  ('e37487cd-9753-54cf-87e2-82f8b7a5dadb', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'ler', array['medicine', 'cure', 'remedy', 'medical treatment', 'balm']::text[], '', 'tp: misikeke (ku); 3.0: mis', NULL, 12),
  ('b7338a31-2c1f-5ede-9ed5-17c2503c2a35', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'til', array['star']::text[], '', '', NULL, 13),
  ('28742ef5-8ed9-5fc5-a332-39a93c2533be', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'rep', array['moon']::text[], '', '', NULL, 14),
  ('f3364b00-3bb2-5519-ac9f-42e2a0dabeb7', '980089b2-0aa9-5c51-b47e-6c239a10a211', 'rek', array['lightning spark']::text[], '', '', NULL, 15),
  ('68aef012-7df8-5d5d-81a2-6db528bfed4b', '980089b2-0aa9-5c51-b47e-6c239a10a211', NULL, array['sand']::text[], '', '', NULL, 16),
  ('a5d9391d-ca95-5ac0-91e7-483727a09305', '980089b2-0aa9-5c51-b47e-6c239a10a211', NULL, array['mountain']::text[], '', '', NULL, 17),
  ('ab01eae3-e3d7-58b2-98a8-e0d89002a856', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'zil', array['body', 'physical form', 'torso', 'organism', 'physical state']::text[], '', 'tp: sijelo; 3.0: yel', NULL, 1),
  ('c91f9779-91d5-5c3d-aa01-15a17a495945', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'nev', array['plant', 'vegetation', 'herb', 'grass', 'leaf', 'foliage']::text[], '', 'tp: kasi; 3.0: mal', NULL, 2),
  ('6d9fa77c-8938-5738-8a05-7f7e5de27739', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'not', array['tree']::text[], '', '', NULL, 3),
  ('282d3134-85c4-5a35-8f15-bf7c7bef34ba', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'dan', array['flower']::text[], '', '', NULL, 4),
  ('c1d4cce4-a7e4-57f5-b0ec-29b39a3b76f2', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'vic', array['bush']::text[], '', '', NULL, 5),
  ('deeb1e2d-794b-5501-9ac6-822648934f44', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'cut', array['grass']::text[], '', '', NULL, 6),
  ('e4554786-aab2-5f4a-b010-2937e0413e6a', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'yun', array['fruit', 'vegetable', 'edible plant part', 'berry', 'nut']::text[], '', 'tp: kili; 3.0: fid', NULL, 7),
  ('35aed3b0-3b0c-57c1-9d19-e1fcc645de6b', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'mag', array['fungus', 'mushroom', 'mold', 'lichen', 'spore-bearer']::text[], '', 'tp: soko (ku); 3.0: sok', NULL, 8),
  ('0a599e5e-1c68-5a84-8146-ea0d0b2727d5', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'won', array['land animal', 'mammal', 'beast', 'fuzzy creature']::text[], '', 'tp: soweli; 3.0: wel', NULL, 9),
  ('aa97df9d-74b1-56b9-8c4f-124cd1fead20', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'fen', array['bird', 'flying creature', 'winged animal']::text[], '', 'tp: waso; 3.0: wao', NULL, 10),
  ('49efc437-5d41-5098-aab6-11883cf4c616', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'wad', array['reptile', 'amphibian', 'scaly or creeping animal']::text[], '', 'tp: akesi; 3.0: tav', NULL, 11),
  ('4aeb28fd-df2f-5de7-bc2f-7a41af9bfc57', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'yom', array['fish', 'marine animal', 'aquatic creature']::text[], '', 'tp: kala; 3.0: ked', NULL, 12),
  ('fbb90202-d4bf-55cf-84a3-a26efe5665cd', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'jar', array['bug', 'insect', 'ant', 'spider', 'small arthropod']::text[], '', 'tp: pipi; 3.0: mum', NULL, 13),
  ('f9b15246-28ff-502f-8820-df70093f2703', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'sor', array['head', 'skull', 'upper extremity', 'leading part']::text[], '', 'tp: lawa; 3.0: yob', NULL, 14),
  ('78452575-731c-5512-8831-b52deaebf155', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'gum', array['mouth', 'lips', 'oral cavity', 'jaw', 'beak']::text[], '', 'tp: uta; 3.0: uta', NULL, 15),
  ('9271ee1b-73de-59d0-a571-3a9c49b15c6f', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'yal', array['hand', 'arm', 'tactile organ', 'forelimb', 'branch-limb']::text[], '', 'tp: luka; 3.0: uka', NULL, 16),
  ('e94427e8-0817-5739-bf70-8a27544d5a16', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'bam', array['foot', 'leg', 'organ of locomotion', 'lower limb']::text[], '', 'tp: noka; 3.0: ven', NULL, 17),
  ('bcd9d438-2363-5061-8db2-df2fa0d9eb5d', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'yuv', array['internal organ', 'stomach', 'belly', 'viscera', 'womb']::text[], '', 'tp: insa; 3.0: mem', NULL, 18),
  ('cf4cb950-1f05-5fcd-a821-55f106c615ed', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'von', array['heartbeating', 'heart', 'pulse organ', 'core vitality']::text[], '', 'tp: pilin; 3.0: gin', NULL, 19),
  ('74e08385-f55a-58de-a79a-b8bba9484642', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'bel', array['skin', 'bark', 'peel', 'shell', 'hide', 'outer membrane']::text[], '', 'tp: selo; 3.0: bun/lin', NULL, 20),
  ('9870fd7f-bdf8-5150-99fc-b5cdc3c6bd7f', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'nos', array['eat', 'drink', 'consume', 'swallow', 'ingest', 'nourishment']::text[], '', 'tp: moku; 3.0: neg/yod', NULL, 21),
  ('ff54aa86-84d0-577a-bc90-ed1f5ee9b502', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'lib', array['sleep', 'rest', 'slumber', 'dormant state']::text[], '', 'tp: lape; 3.0: den/pid', NULL, 22),
  ('d8acc711-edba-5e5a-99d8-ffb7f16a1d2c', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'yam', array['sex', 'sexual or intimate bodily union', 'mate']::text[], '', 'tp: unpa; 3.0: upa', NULL, 23),
  ('d397c6bd-ef31-5a15-b2ea-650d64c79164', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'lan', array['dead', 'dying', 'death', 'lifeless', 'fatal']::text[], '', 'tp: moli; 3.0: wul', NULL, 24),
  ('259da8ab-d854-5259-bd72-b19cfcab75d7', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'yul', array['female', 'woman', 'feminine', 'maternal']::text[], '', 'tp: meli; 3.0: mel', NULL, 25),
  ('46216535-11cd-57b4-b5b0-5f64eb901b78', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'nuf', array['male', 'man', 'masculine', 'paternal']::text[], '', 'tp: mije; 3.0: men', NULL, 26),
  ('f6d14722-ed66-5d6b-b440-c15b15227c51', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'meb', array['non-binary', 'transgender', 'gender-diverse', 'queer']::text[], '', 'tp: tonsi (ku); 3.0: ton', NULL, 27),
  ('a3633dfc-24a0-5157-8464-9a81288c2841', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'tiv', array['wing fin']::text[], '', '', NULL, 28),
  ('74a3c249-bef5-5abc-8a6d-8419c216fbfc', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'hul', array['tail rudder']::text[], '', '', NULL, 29),
  ('23eef888-725c-5522-a987-a1a693d7fc53', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'tok', array['tooth']::text[], '', '', NULL, 30),
  ('293e2055-0239-5743-a070-5e215e3efe10', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'gap', array['claw']::text[], '', '', NULL, 31),
  ('fabcf5a2-7028-5913-a6ce-cd390996cda5', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'jes', array['flesh']::text[], '', '', NULL, 32),
  ('44a8ccd1-8004-5e54-877e-c1c0b7a4ee99', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'beg', array['shell']::text[], '', '', NULL, 33),
  ('351f763a-e7ab-5fc8-9a5a-e71f7154d1a1', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'jeg', array['antenna']::text[], '', '', NULL, 34),
  ('674bd08e-9de2-54ea-af64-e54ff12b775b', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'wud', array['bone']::text[], '', '', NULL, 35),
  ('8a1f2ed4-21dc-5d6b-9c8d-fc32e3bf28fc', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'ver', array['heartbeating']::text[], '', '', NULL, 36),
  ('f6b79d78-08c7-583f-b846-43205d49e0cc', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'for', array['breathing']::text[], '', '', NULL, 37),
  ('0026a515-f5c1-504b-ae04-dae08d8a823c', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'bon', array['digesting metabolize']::text[], '', '', NULL, 38),
  ('71e79b42-db7c-5adc-bb33-4614bba1211c', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', NULL, array['dog']::text[], '', '', NULL, 39),
  ('66f613eb-6fab-57b8-9692-41c927937f4d', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', NULL, array['cat']::text[], '', '', NULL, 40),
  ('45838517-5a4b-534b-a933-0c444a63f561', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', NULL, array['horse']::text[], '', '', NULL, 41),
  ('77ce1629-9a35-55c7-b181-b03b11b694b7', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'ral', array['move', 'motion', 'travel', 'go', 'shift', 'kinetic displacement']::text[], '', 'tp: tawa; 3.0: pim', NULL, 1),
  ('daaff3c9-cc6a-5a2c-921a-8acb5bf99c9a', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'lur', array['arrive', 'come', 'become', 'emerge', 'happen', 'summon']::text[], '', 'tp: kama; 3.0: mog', NULL, 2),
  ('4cb5fb43-e8a2-5fe5-9e25-7d4a1b86f5fe', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'mol', array['stay', 'wait', 'endure', 'remain', 'keep', 'protect', 'conserve']::text[], '', 'tp: awen; 3.0: wog', NULL, 3),
  ('0d6eee7a-3df4-57b0-b708-3c6b8d81a925', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'yic', array['do', 'act', 'work', 'make', 'build', 'construct', 'labor']::text[], '', 'tp: pali; 3.0: fam', NULL, 4),
  ('aec2ff5c-5dfc-5518-a3f7-b51c7d99f371', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'wif', array['give', 'send', 'emit', 'release', 'put', 'provide', 'transfer']::text[], '', 'tp: pana; 3.0: fap', NULL, 5),
  ('7d89c2da-edb1-5e0e-a92f-339455fac055', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'nob', array['have', 'hold', 'carry', 'contain', 'grasp', 'retain']::text[], '', 'tp: jo; 3.0: tus', NULL, 6),
  ('8fe2f369-a805-5633-802d-12141c89abe7', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'sum', array['take', 'seize', 'grab', 'capture', 'catch', 'appropriate']::text[], '', 'tp: lanpan (ku); 3.0: lan', NULL, 7),
  ('2492ebd4-dca0-54d1-b03a-a5ff5390955b', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'sir', array['hunt', 'forage', 'search for', 'pursue', 'gather']::text[], '', 'tp: alasa; 3.0: kog', NULL, 8),
  ('d7fe1dc4-3929-5eb0-ad19-95264fa369fc', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'rab', array['split', 'cut', 'slice', 'divide', 'sever', 'chop', 'piece']::text[], '', 'tp: kipisi (ku); 3.0: isi', NULL, 9),
  ('4458152f-48e5-5647-b988-866f6f955254', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'mac', array['break', 'damage', 'shatter', 'botch', 'harm', 'disrupt']::text[], '', 'tp: pakala; 3.0: fis', NULL, 10),
  ('54349889-b592-5f13-b4d0-69f71ac17919', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'hiv', array['fight', 'battle', 'struggle', 'compete', 'collide', 'challenge']::text[], '', 'tp: utala; 3.0: gal', NULL, 11),
  ('fd487d81-8fb2-53bc-a3eb-20c0f61308f9', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'zem', array['open', 'begin', 'start', 'turn on', 'initiate', 'unlock']::text[], '', 'tp: open; 3.0: pes', NULL, 12),
  ('f4265f8c-8bd3-5d67-84ab-9c69d1e4916c', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'lun', array['finish', 'end', 'close', 'complete', 'stop', 'extinguish']::text[], '', 'tp: pini; 3.0: gon', NULL, 13),
  ('5c5fe35b-91cf-5072-8727-3e3137377ebe', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'bub', array['crawl']::text[], '', '', NULL, 14),
  ('19fa54b3-c76a-51a0-bb1a-0fc28fce38df', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'vuf', array['walk']::text[], '', '', NULL, 15),
  ('47e392f1-7bb9-5297-bf66-b7e5bd3cdba9', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'zas', array['run']::text[], '', '', NULL, 16),
  ('c0f5fda9-76d0-5233-ba4f-3e8396f9afcc', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'ris', array['fly swim']::text[], '', '', NULL, 17),
  ('42579d11-f5e7-59c2-b9dd-106232258f70', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'mid', array['float']::text[], '', '', NULL, 18),
  ('a4b40ca6-39cf-5000-ac18-4a25c1736b2f', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'kub', array['fall']::text[], '', '', NULL, 19),
  ('4a41b263-0366-5048-8557-567470e27b38', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'ful', array['flow circulate']::text[], '', '', NULL, 20),
  ('77ed2850-835c-50c9-b920-4861680dc607', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'yof', array['blockage stuck']::text[], '', '', NULL, 21),
  ('7167e208-4f6e-5dc1-a649-fa164bdb56fa', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'min', array['attract']::text[], '', '', NULL, 22),
  ('31286dcc-b8d1-57cf-901d-3a34ff8aac31', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'fus', array['repel']::text[], '', '', NULL, 23),
  ('fa09e261-9130-5558-9b08-d78ec52bdb75', '64f1f63c-144e-5e94-9417-b9c435026ab6', NULL, array['push compress']::text[], '', '', NULL, 24),
  ('087bbeaf-a350-5a4a-9e37-c30506758797', '64f1f63c-144e-5e94-9417-b9c435026ab6', NULL, array['pull stretch']::text[], '', '', NULL, 25),
  ('9711b80d-7ada-509a-baad-887f54cb72f4', '64f1f63c-144e-5e94-9417-b9c435026ab6', NULL, array['expand diffuse']::text[], '', '', NULL, 26),
  ('866b80e2-8001-5119-894a-4728c08ee6c8', '64f1f63c-144e-5e94-9417-b9c435026ab6', NULL, array['contract concentrate']::text[], '', '', NULL, 27),
  ('274ed539-9a2a-582c-ac5c-4a03b7b04e86', '1aa4401d-361b-571c-b364-e0065d72c52c', 'tun', array['tool', 'implement', 'machine', 'device', 'apparatus']::text[], '', 'tp: ilo; 3.0: vus', NULL, 1),
  ('68252f6c-c2c7-50c9-b707-09c698b73546', '1aa4401d-361b-571c-b364-e0065d72c52c', 'lad', array['container', 'vessel', 'bag', 'box', 'bowl', 'cup', 'drawer']::text[], '', 'tp: poki; 3.0: kos', NULL, 2),
  ('61f18d2d-04e3-5623-8784-e4d7b5199910', '1aa4401d-361b-571c-b364-e0065d72c52c', 'wom', array['indoor space', 'room', 'house', 'building', 'shelter', 'chamber']::text[], '', 'tp: tomo; 3.0: pob', NULL, 3),
  ('a161b2a4-422e-53cc-a875-619873bb1ee9', '1aa4401d-361b-571c-b364-e0065d72c52c', 'lom', array['flat surface', 'horizontal surface', 'table', 'bed', 'floor', 'platform', 'stage']::text[], '', 'tp: supa; 3.0: nav', NULL, 4),
  ('d95131c2-a761-53b4-ba3d-a07cfe274af0', '1aa4401d-361b-571c-b364-e0065d72c52c', 'wir', array['cloth', 'fabric', 'clothing', 'textile', 'curtain', 'privacy layer']::text[], '', 'tp: len; 3.0: len', NULL, 5),
  ('9c8b520b-5432-5e10-bb42-7ff5182b7734', '1aa4401d-361b-571c-b364-e0065d72c52c', 'yip', array['flat object', 'flat thin object', 'page', 'book', 'card', 'document', 'screen']::text[], '', 'tp: lipu; 3.0: seg', NULL, 6),
  ('a5db4817-045b-54c2-9f89-3e238662623b', '1aa4401d-361b-571c-b364-e0065d72c52c', 'kal', array['cord', 'string', 'rope', 'thread', 'hair', 'wire', 'filament']::text[], '', 'tp: linja; 3.0: yul', NULL, 7),
  ('20b7f4c1-9769-5d62-992e-2cd5582dc33a', '1aa4401d-361b-571c-b364-e0065d72c52c', 'mud', array['rod', 'stick', 'branch', 'pole', 'shaft', 'long rigid object']::text[], '', 'tp: palisa; 3.0: nig', NULL, 8),
  ('a3df34f4-93a4-521d-8201-ecfc13a1b73c', '1aa4401d-361b-571c-b364-e0065d72c52c', 'kek', array['block', 'cube', 'square', 'brick', 'angular polyhedron', 'step']::text[], '', 'tp: leko (ku); 3.0: vav', NULL, 9),
  ('eb8dd784-05ff-5121-8858-a9637e61b39c', '1aa4401d-361b-571c-b364-e0065d72c52c', 'nem', array['ball']::text[], '', '', NULL, 10),
  ('a30244f5-cf14-5971-a7a6-a0d323e8844a', '1aa4401d-361b-571c-b364-e0065d72c52c', 'lin', array['wheel']::text[], '', '', NULL, 11),
  ('31db6c5c-7ee7-594e-8c2c-baabc114c795', '1aa4401d-361b-571c-b364-e0065d72c52c', 'lut', array['money', 'currency', 'wealth', 'trade medium', 'resource store']::text[], '', 'tp: mani; 3.0: gan', NULL, 12),
  ('b7e2c892-0fcb-555f-acd6-c50feec00ef7', '1aa4401d-361b-571c-b364-e0065d72c52c', 'sip', array['arch']::text[], '', '', NULL, 13),
  ('9ed6eabb-7886-5b66-aebe-45525663fcf9', '1aa4401d-361b-571c-b364-e0065d72c52c', 'zet', array['machine']::text[], '', '', NULL, 14),
  ('bde2f780-93d4-5d27-b92f-bfe45a3d95ba', '1aa4401d-361b-571c-b364-e0065d72c52c', 'cor', array['ramp incline']::text[], '', '', NULL, 15),
  ('8d4db8ae-f1ba-5d3e-8278-73b767458d41', '1aa4401d-361b-571c-b364-e0065d72c52c', 'zeb', array['step']::text[], '', '', NULL, 16),
  ('acef2f27-a8cd-598c-9169-e0c04b1c15ce', '1aa4401d-361b-571c-b364-e0065d72c52c', 'bet', array['bridge']::text[], '', '', NULL, 17),
  ('06f950e6-7404-565c-aeda-20d6ca3c6157', '1aa4401d-361b-571c-b364-e0065d72c52c', 'vap', array['pillar']::text[], '', '', NULL, 18),
  ('78a9e629-3a76-5e6f-b3a6-ee2bdacad655', '1aa4401d-361b-571c-b364-e0065d72c52c', 'pab', array['pipe']::text[], '', '', NULL, 19),
  ('03f9984a-0d31-5e63-a52b-92120295ebc5', '1aa4401d-361b-571c-b364-e0065d72c52c', NULL, array['metal']::text[], '', '', NULL, 20),
  ('7e5a537d-1839-563e-b781-317a501805dd', '1aa4401d-361b-571c-b364-e0065d72c52c', NULL, array['faucet source']::text[], '', '', NULL, 21),
  ('bfe6d6c1-c31d-5577-8047-7f3f66734aa8', '1aa4401d-361b-571c-b364-e0065d72c52c', NULL, array['drain']::text[], '', '', NULL, 22),
  ('2c2adb8d-d8b2-5ff1-88c8-d5eb812d2aaf', '1aa4401d-361b-571c-b364-e0065d72c52c', NULL, array['basin tub']::text[], '', '', NULL, 23),
  ('f9d0288b-ba97-50a4-96f7-3cac8b83e288', '1aa4401d-361b-571c-b364-e0065d72c52c', NULL, array['vehicle ship']::text[], '', '', NULL, 24),
  ('b142a07e-2686-58d8-8cc9-e3b41cc736c7', '1aa4401d-361b-571c-b364-e0065d72c52c', NULL, array['ornament gem']::text[], '', '', NULL, 25),
  ('a62f9dec-5fcc-50fe-ba64-d9555cfa7e51', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'ran', array['see', 'look', 'watch', 'observe', 'examine', 'visual perception']::text[], '', 'tp: lukin; 3.0: som', NULL, 1),
  ('8ba44c67-6ed8-591d-9838-d8dd2fd897f0', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'wev', array['hear', 'listen', 'auditory perception', 'attend to sound']::text[], '', 'tp: kute; 3.0: tun', NULL, 2),
  ('5ee33044-ae1e-5891-9ff8-d0edc4298db8', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'lel', array['sound', 'noise', 'voice', 'resonance', 'acoustic vibration']::text[], '', 'tp: kalama; 3.0: sul', NULL, 3),
  ('7f249571-b757-517d-be73-d8d08e8f814b', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'mul', array['color', 'hue', 'pigment', 'dye', 'chromatic quality']::text[], '', 'tp: kule; 3.0: non', NULL, 4),
  ('7204f410-1a1f-501d-956f-bc71109ef3fd', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'wil', array['white', 'pale', 'light-colored', 'bleached']::text[], '', 'tp: walo; 3.0: kap', NULL, 5),
  ('dc6affdc-7480-5ac7-996b-24123434a955', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'tom', array['black', 'dark', 'unlit', 'shadow-colored']::text[], '', 'tp: pimeja; 3.0: kev', NULL, 6),
  ('461a1007-e61b-5d15-9bf1-c364cfbee8d8', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', NULL, array['grey']::text[], '', '', NULL, 7),
  ('124498bb-af61-57dc-8afa-40e590f9fbe2', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', NULL, array['brown']::text[], '', '', NULL, 8),
  ('b8124e92-c42d-5e49-9d11-526d33844e56', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'nif', array['red', 'crimson', 'warm-hued', 'scarlet']::text[], '', 'tp: loje; 3.0: tes', NULL, 9),
  ('a77c34e6-c804-545e-9299-1ae9d12f0d58', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'den', array['yellow', 'amber', 'golden', 'sunlit-hued']::text[], '', 'tp: jelo; 3.0: gus', NULL, 10),
  ('0290869b-42d2-5f43-9639-1dace398ad5e', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'nel', array['blue', 'cool-hued', 'azure']::text[], '', 'tp: laso; 3.0: fev/tos', NULL, 11),
  ('ab9f05eb-c69c-5418-819b-0f77f0a8ec8e', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', NULL, array['green', 'viridian']::text[], '', '', NULL, 12),
  ('bfb8292f-6f09-543a-b793-67aa84576f71', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', NULL, array['magenta', 'violet', 'purple']::text[], '', '', NULL, 13),
  ('f9edbac9-4c35-51b2-97b7-ed3272f62c58', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', NULL, array['cyan']::text[], '', '', NULL, 14),
  ('d647a122-e4b1-5767-b156-1cf57b8b95a3', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'zed', array['taste']::text[], '', '', NULL, 15),
  ('a084b8bb-8b2e-558a-9f40-ffd2746a88c5', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'mev', array['sweet', 'fragrant', 'pleasant-tasting', 'cute', 'gentle']::text[], '', 'tp: suwi; 3.0: pap/tip/hip', NULL, 16),
  ('a3dd0048-418b-5a8c-813c-41d493a9798c', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', NULL, array['salty']::text[], '', '', NULL, 17),
  ('e9c4ea4f-f21a-5853-877e-f08f1076dc89', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'mut', array['spice', 'seasoning', 'ornament', 'extra sensory zest']::text[], '', 'tp: namako (ku); 3.0: ako', NULL, 18),
  ('4a1ac673-7bdf-579b-8368-86ce2bd14fc1', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'ras', array['disgusting', 'foul', 'toxic', 'rotting', 'unsanitary', 'filthy']::text[], '', 'tp: jaki; 3.0: wub', NULL, 19),
  ('7b5913ab-4294-5fe9-beb4-3bd1ac6308ff', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'lig', array['new', 'fresh', 'young', 'novel', 'unspoiled']::text[], '', 'tp: sin; 3.0: sin/ful', NULL, 20),
  ('eede1ced-a8de-55fa-a125-f4f4291f51df', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'yef', array['strange', 'unusual', 'eccentric', 'altered', 'intoxicated']::text[], '', 'tp: nasa; 3.0: yem', NULL, 21),
  ('65641e6b-103c-5321-bf0e-644da2558dcd', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'lor', array['strong', 'powerful', 'intense', 'energetic', 'forceful']::text[], '', 'tp: wawa; 3.0: dun', NULL, 22),
  ('73db2940-8502-5f88-85ef-0764876c813d', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'ged', array['feel-touch']::text[], '', '', NULL, 23),
  ('93c27c4a-6fd9-5f64-8c9c-b6ee2a291ff0', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'ket', array['warm']::text[], '', '', NULL, 24),
  ('66a6e3f7-4268-5f21-92da-ac49085275bd', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'tet', array['cold', 'cool', 'frigid', 'chilled', 'raw/uncooked']::text[], '', 'tp: lete; 3.0: rap/kun', NULL, 25),
  ('e6dd39f5-6ede-5d79-b264-583547500152', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', NULL, array['harmony']::text[], '', '', NULL, 26),
  ('e1b99dc7-a20e-543c-b998-510d81a3520f', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'fum', array['feel', 'emotion', 'experience', 'intuition', 'internal state']::text[], '', 'tp: pilin; 3.0: tad', NULL, 1),
  ('bbb0e837-a2ef-56d7-87c2-c1a086c5817c', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'pom', array['know', 'understand', 'skill', 'wisdom', 'cognition', 'memory']::text[], '', 'tp: sona; 3.0: son', NULL, 2),
  ('57164296-5b76-5795-a186-3f2bb0ac20a2', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'wor', array['control', 'lead', 'guide', 'plan', 'regulate', 'govern', 'decide']::text[], '', 'tp: lawa; 3.0: lam', NULL, 3),
  ('d6deff50-e51d-5159-bbf3-8c55837b7fec', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'sun', array['love', 'affection', 'compassion', 'care', 'deep respect']::text[], '', 'tp: olin; 3.0: sen', NULL, 4),
  ('edfaa381-2eeb-5eda-9d11-3b636624937f', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'zar', array['fear', 'terror', 'horror', 'dread', 'monster', 'alarm']::text[], '', 'tp: monsuta (ku); 3.0: bod/pav', NULL, 5),
  ('73c3f593-c175-5be9-abdc-72bd73f32537', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'mim', array['play', 'game', 'art', 'recreation', 'amusement', 'humor']::text[], '', 'tp: musi; 3.0: umi', NULL, 6),
  ('457a5194-5e31-56e1-9fdb-f45978b7933b', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'miv', array['sacred', 'awe-inspiring', 'transcendent', 'spiritual', 'lofty']::text[], '', 'tp: sewi; 3.0: ewi', NULL, 7),
  ('402e3b6d-d060-50dc-a156-00309c630469', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'yag', array['bad', 'harmful', 'negative', 'defective', 'problematic']::text[], '', 'tp: ike; 3.0: rum', NULL, 8),
  ('ed015e05-c012-5c2b-9be6-1a80c97ad4e7', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'zom', array['good', 'positive', 'harmonious', 'beneficial', 'simple', 'valid']::text[], '', 'tp: pona; 3.0: hol/fud', NULL, 9),
  ('cf8a08c4-1ea8-59b1-af81-858ba439eabb', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'wag', array['awesome', 'epic', 'marvelous', 'extraordinary', 'sublime']::text[], '', 'tp: epiku (ku); 3.0: tag', NULL, 10),
  ('e11d0363-2b79-53d2-ab3f-2907338758ee', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', 'zag', array['think', 'ponder', 'reflect']::text[], '', '', NULL, 11),
  ('b1b24b1f-396f-5a2b-a7a6-6391fe207d7e', '77614af3-f7f6-5bb4-880c-a473bc39cbd3', NULL, array['memory remember']::text[], '', '', NULL, 12),
  ('9aeac66d-1124-5a8f-bac6-d28b7aeab18f', '420929a3-9b94-5457-8bcd-99366476c9e3', 'wol', array['person', 'human', 'somebody', 'conscious agent']::text[], '', 'tp: jan; 3.0: yan', NULL, 1),
  ('9101e997-8ac1-5b9e-b695-1cf516e47a03', '420929a3-9b94-5457-8bcd-99366476c9e3', 'non', array['parent', 'ancestor', 'creator', 'caretaker', 'sustainer', 'origin']::text[], '', 'tp: mama; 3.0: leg', NULL, 2),
  ('dfabeeb2-e27d-5ba9-9096-a200a2bfbbda', '420929a3-9b94-5457-8bcd-99366476c9e3', 'mat', array['group', 'community', 'society', 'team', 'company', 'tribe']::text[], '', 'tp: kulupu; 3.0: kua', NULL, 3),
  ('02aad4f3-c38e-5a38-bf14-151d7761ac50', '420929a3-9b94-5457-8bcd-99366476c9e3', 'zir', array['communicate', 'speak', 'say', 'language', 'discourse']::text[], '', 'tp: toki; 3.0: tok', NULL, 4),
  ('7031acb1-998c-52bf-b8c0-460c9e7646de', '420929a3-9b94-5457-8bcd-99366476c9e3', 'bim', array['name', 'word', 'term', 'title', 'lexical identifier']::text[], '', 'tp: nimi; 3.0: nim', NULL, 5),
  ('b41258e3-68bd-5908-b0fa-d0b4a7e41160', '420929a3-9b94-5457-8bcd-99366476c9e3', 'wot', array['image', 'picture', 'symbol', 'mark', 'writing', 'representation']::text[], '', 'tp: sitelen; 3.0: mev', NULL, 6),
  ('5f618466-4948-56a3-a68b-506b87e95859', '420929a3-9b94-5457-8bcd-99366476c9e3', 'fir', array['way', 'path', 'method', 'custom', 'doctrine', 'tradition', 'system']::text[], '', 'tp: nasin; 3.0: bed', NULL, 7),
  ('28ce48b9-d1b5-5509-855b-a1d7dabb6229', '420929a3-9b94-5457-8bcd-99366476c9e3', 'ror', array['market', 'trade', 'exchange', 'shop', 'business transaction']::text[], '', 'tp: esun; 3.0: esu', NULL, 8),
  ('a1b5987f-0e29-5b52-a7f2-9552fd189b92', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'tul', array['size', 'magnitude', 'scale', 'dimension', 'extent', 'bulk']::text[], '', 'tp: suli/lili; neutral scale root', NULL, 1),
  ('3cbff9c3-00a3-55b6-9223-4cd757de4b24', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'wak', array['time', 'duration', 'moment', 'period', 'occasion', 'tempo']::text[], '', 'tp: tenpo; 3.0: epo', NULL, 2),
  ('4103c70b-ccf7-5ced-965f-4a2d47d528f2', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'rol', array['center', 'inside', 'interior', 'core', 'midst']::text[], '', 'tp: insa; 3.0: yin', NULL, 3),
  ('608a8f16-74a9-500d-a137-70cce3d5d719', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'ren', array['front', 'face', 'anterior', 'wall', 'foremost surface']::text[], '', 'tp: sinpin; 3.0: pin/vog', NULL, 4),
  ('a13fb304-c661-54e2-8d49-921e91439149', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'wod', array['back', 'rear', 'behind', 'posterior']::text[], '', 'tp: monsi; 3.0: his', NULL, 5),
  ('fae416a3-2323-5038-999a-e4eb5c2887e8', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'vum', array['side', 'hip', 'edge', 'vicinity', 'adjacency', 'flank']::text[], '', 'tp: poka; 3.0: ben', NULL, 6),
  ('60977843-19f8-5f29-82ac-63520e44b478', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'wit', array['top', 'area above', 'summit', 'elevation', 'upper part']::text[], '', 'tp: sewi; 3.0: lub', NULL, 7),
  ('395b03d8-dec5-5c2b-8605-35c7419de823', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'nag', array['bottom', 'area below', 'base', 'foundation', 'downward']::text[], '', 'tp: anpa; 3.0: yim/rid', NULL, 8),
  ('4a4ca6a1-34a1-5eae-9a99-89101a7d3ccb', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'hum', array['round', 'circle', 'sphere', 'ball', 'wheel', 'cycle', 'loop']::text[], '', 'tp: sike; 3.0: big', NULL, 9),
  ('e32ed9ed-ab44-5e32-80f8-5c9a7bf232c3', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'mem', array['same', 'similar', 'equal', 'parallel', 'peer', 'counterpart']::text[], '', 'tp: sama; 3.0: sam', NULL, 10),
  ('c0eda12f-19fc-5022-8f48-bbc03a9a1d61', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'hil', array['different', 'other', 'altered', 'distinct', 'change', 'variation']::text[], '', 'tp: ante; 3.0: yig', NULL, 11),
  ('30a340ca-9a68-5ad3-a634-7898bacef0e4', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'tar', array['number', 'count', 'quantity', 'math', 'rank']::text[], '', 'tp: nanpa; 3.0: bis', NULL, 12),
  ('769d8fba-1236-5174-9b94-49689d7dd2e0', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'lub', array['logical and', 'logical and (conjunction: TT). both A and B. 2-place truth gate']::text[], '', '3.1: no', NULL, 13),
  ('1414c919-5bc2-50d4-92fc-5012f52ad30e', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'kum', array['logical or', 'logical or (inclusive disjunction: TT', 'TF', 'FT). A', 'B', 'or both. 2-place truth gate']::text[], '', '3.1: ya', NULL, 14),
  ('7b0f517b-2713-5306-b3e4-8ac2176ff18d', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'zek', array['logical xor', 'logical xor (exclusive disjunction: TF', 'FT). either A or B', 'but not both. 2-place truth gate']::text[], '', '3.1: vu', NULL, 15),
  ('5dbff7bc-c865-5d9a-8e99-1b44af2d9826', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'cub', array['logical equiv', 'logical equiv (biconditional equivalence: TT', 'FF). both A and B', 'or neither. 2-place truth gate']::text[], '', '', NULL, 16),
  ('84bc3d05-8f95-5e1f-8590-bbe175eae5d5', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'guc', array['logical nand', 'logical nand (alternative denial: TF', 'FT', 'FF). not both A and B (at most one). 2-place truth gate']::text[], '', '', NULL, 17),
  ('a0edfb26-bc77-5cc7-8e0b-2db7b4acbf68', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'sap', array['logical nor', 'logical nor (joint denial: FF). neither A nor B. 2-place truth gate']::text[], '', '', NULL, 18),
  ('dbd981ca-3509-5475-9423-794e38c21682', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'cer', array['logical imp', 'logical imp (material implication: TT', 'FT', 'FF). if A then B (not A without B). 2-place truth gate']::text[], '', '', NULL, 19),
  ('5081a4e6-f7a4-5163-9c8a-5a285d197a66', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'gur', array['logical proj', 'logical proj (left projection: TT', 'TF). A regardless of whether B (A is true', 'B unconstrained). 2-place truth gate']::text[], '', '', NULL, 20),
  ('af62abaf-a2f1-54dd-8a79-a56e19e86212', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'lag', array['knot']::text[], '', '', NULL, 21),
  ('29dcc5dc-97ba-5062-aa38-8456df89af8e', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'wis', array['spiral']::text[], '', '', NULL, 22),
  ('cb8eb2ef-fac5-587d-8a09-09dd45ba0700', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'zic', array['twist']::text[], '', '', NULL, 23),
  ('8dbaea29-ca42-542d-a767-613f901e41d2', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'ber', array['bend']::text[], '', '', NULL, 24),
  ('102afcf1-ff7b-5e41-bab5-67bea5154b58', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'sen', array['order organized']::text[], '', '', NULL, 25),
  ('300a4bb8-01a2-531c-b0c2-326ca48b3817', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'cod', array['chaos']::text[], '', '', NULL, 26),
  ('f559bfbe-4a15-5cd8-ae2f-f5bd85c1a09e', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'ced', array['sequence']::text[], '', '', NULL, 27),
  ('a9fe8387-0b83-5877-9197-b11492d00d61', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'bem', array['level layer']::text[], '', '', NULL, 28),
  ('f536e2a2-5769-56c1-92ea-7c72d4acce99', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'sep', array['boundary']::text[], '', '', NULL, 29),
  ('0b220a72-7f08-55fc-bf74-abfe7d3fcab4', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'zel', array['random', 'chance', 'luck', 'probability']::text[], '', '', NULL, 30),
  ('fa49484c-e19e-5413-bced-88746c296638', '19d40ca2-e036-54bf-a56d-8bd1e8451774', NULL, array['point dot']::text[], '', '', NULL, 31),
  ('1196f400-7b5a-59bb-8e35-e393d71354d5', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'xes', array['agency', 'volitional actor concept']::text[], '', 'x-transform of es', NULL, 32),
  ('882bd172-2f3e-582b-8cee-baea488ecdce', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'xom', array['patienthood', 'undergoer concept']::text[], '', 'x-transform of om', NULL, 33),
  ('5fb8b100-8dab-554a-96c2-a208c69090c9', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'gux', array['the past', 'bygone time']::text[], '', 'x-transform of gu', NULL, 34),
  ('3ca642f4-4732-52ba-a1b4-bff49ef498f0', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'yex', array['the future', 'time ahead']::text[], '', 'x-transform of ye', NULL, 35),
  ('9fc04ac6-4b73-5a67-9d12-ab4092c4202b', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'lax', array['abundance', 'high degree concept']::text[], '', 'x-transform of la', NULL, 36),
  ('50482ce6-ef05-573c-b7d4-a620a3c13ad4', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'tix', array['scarcity', 'low degree concept']::text[], '', 'x-transform of ti', NULL, 37),
  ('32a77849-8889-5d8f-9e4d-bde0cb6b6420', '19d40ca2-e036-54bf-a56d-8bd1e8451774', 'six', array['opposition', 'inverse concept']::text[], '', 'x-transform of si', NULL, 38);

insert into public.word_sound_features (word_id, sound_feature_id) values
  ('6ed0fbf4-57a6-54e5-8295-6fd8e9f72717', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('cfa2b122-6fe1-5b90-9242-2a9454fe8ca7', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('cfa2b122-6fe1-5b90-9242-2a9454fe8ca7', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('85aafc9c-e601-5d5d-a49d-9eed4d84b07e', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('85aafc9c-e601-5d5d-a49d-9eed4d84b07e', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('e9f3d82d-fbdc-5045-bd6b-691f03daba85', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('e9f3d82d-fbdc-5045-bd6b-691f03daba85', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('d9988f12-97bd-5e18-af4f-f04da7c41585', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('773a76e0-aa6d-5ed2-96bc-68d05476fc1b', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('773a76e0-aa6d-5ed2-96bc-68d05476fc1b', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('ddf6420d-6502-5335-af31-0deb21b607e2', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('ddf6420d-6502-5335-af31-0deb21b607e2', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('f78b8a49-696f-5d71-9764-59939eb41ab5', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('f78b8a49-696f-5d71-9764-59939eb41ab5', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('cce005b1-817f-5bab-b6c6-1a7765ad8cef', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('6367a1c8-f0b8-5b8c-b6a6-c3f6f4398abf', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('6367a1c8-f0b8-5b8c-b6a6-c3f6f4398abf', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('abe8b418-79bb-55ab-9bc4-d01d32c4c659', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('e37487cd-9753-54cf-87e2-82f8b7a5dadb', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('e37487cd-9753-54cf-87e2-82f8b7a5dadb', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('b7338a31-2c1f-5ede-9ed5-17c2503c2a35', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('28742ef5-8ed9-5fc5-a332-39a93c2533be', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('28742ef5-8ed9-5fc5-a332-39a93c2533be', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('f3364b00-3bb2-5519-ac9f-42e2a0dabeb7', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('f3364b00-3bb2-5519-ac9f-42e2a0dabeb7', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('ab01eae3-e3d7-58b2-98a8-e0d89002a856', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('c91f9779-91d5-5c3d-aa01-15a17a495945', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('c91f9779-91d5-5c3d-aa01-15a17a495945', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('6d9fa77c-8938-5738-8a05-7f7e5de27739', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('282d3134-85c4-5a35-8f15-bf7c7bef34ba', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('deeb1e2d-794b-5501-9ac6-822648934f44', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('e4554786-aab2-5f4a-b010-2937e0413e6a', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('35aed3b0-3b0c-57c1-9d19-e1fcc645de6b', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('35aed3b0-3b0c-57c1-9d19-e1fcc645de6b', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('0a599e5e-1c68-5a84-8146-ea0d0b2727d5', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('0a599e5e-1c68-5a84-8146-ea0d0b2727d5', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('aa97df9d-74b1-56b9-8c4f-124cd1fead20', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('aa97df9d-74b1-56b9-8c4f-124cd1fead20', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('49efc437-5d41-5098-aab6-11883cf4c616', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('49efc437-5d41-5098-aab6-11883cf4c616', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('4aeb28fd-df2f-5de7-bc2f-7a41af9bfc57', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('4aeb28fd-df2f-5de7-bc2f-7a41af9bfc57', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('fbb90202-d4bf-55cf-84a3-a26efe5665cd', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('fbb90202-d4bf-55cf-84a3-a26efe5665cd', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('f9b15246-28ff-502f-8820-df70093f2703', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('78452575-731c-5512-8831-b52deaebf155', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('9271ee1b-73de-59d0-a571-3a9c49b15c6f', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('e94427e8-0817-5739-bf70-8a27544d5a16', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('bcd9d438-2363-5061-8db2-df2fa0d9eb5d', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('cf4cb950-1f05-5fcd-a821-55f106c615ed', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('74e08385-f55a-58de-a79a-b8bba9484642', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('74e08385-f55a-58de-a79a-b8bba9484642', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('9870fd7f-bdf8-5150-99fc-b5cdc3c6bd7f', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('ff54aa86-84d0-577a-bc90-ed1f5ee9b502', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('ff54aa86-84d0-577a-bc90-ed1f5ee9b502', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('d8acc711-edba-5e5a-99d8-ffb7f16a1d2c', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('d397c6bd-ef31-5a15-b2ea-650d64c79164', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('d397c6bd-ef31-5a15-b2ea-650d64c79164', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('259da8ab-d854-5259-bd72-b19cfcab75d7', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('46216535-11cd-57b4-b5b0-5f64eb901b78', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('f6d14722-ed66-5d6b-b440-c15b15227c51', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('23eef888-725c-5522-a987-a1a693d7fc53', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('293e2055-0239-5743-a070-5e215e3efe10', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('fabcf5a2-7028-5913-a6ce-cd390996cda5', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('8a1f2ed4-21dc-5d6b-9c8d-fc32e3bf28fc', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('f6b79d78-08c7-583f-b846-43205d49e0cc', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('f6b79d78-08c7-583f-b846-43205d49e0cc', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('0026a515-f5c1-504b-ae04-dae08d8a823c', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('77ce1629-9a35-55c7-b181-b03b11b694b7', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('daaff3c9-cc6a-5a2c-921a-8acb5bf99c9a', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('4cb5fb43-e8a2-5fe5-9e25-7d4a1b86f5fe', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('0d6eee7a-3df4-57b0-b708-3c6b8d81a925', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('aec2ff5c-5dfc-5518-a3f7-b51c7d99f371', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('7d89c2da-edb1-5e0e-a92f-339455fac055', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('8fe2f369-a805-5633-802d-12141c89abe7', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('8fe2f369-a805-5633-802d-12141c89abe7', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('2492ebd4-dca0-54d1-b03a-a5ff5390955b', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('2492ebd4-dca0-54d1-b03a-a5ff5390955b', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('d7fe1dc4-3929-5eb0-ad19-95264fa369fc', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('d7fe1dc4-3929-5eb0-ad19-95264fa369fc', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('4458152f-48e5-5647-b988-866f6f955254', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('54349889-b592-5f13-b4d0-69f71ac17919', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('fd487d81-8fb2-53bc-a3eb-20c0f61308f9', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('fd487d81-8fb2-53bc-a3eb-20c0f61308f9', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('f4265f8c-8bd3-5d67-84ab-9c69d1e4916c', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('5c5fe35b-91cf-5072-8727-3e3137377ebe', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('c0f5fda9-76d0-5233-ba4f-3e8396f9afcc', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('42579d11-f5e7-59c2-b9dd-106232258f70', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('274ed539-9a2a-582c-ac5c-4a03b7b04e86', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('68252f6c-c2c7-50c9-b707-09c698b73546', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('61f18d2d-04e3-5623-8784-e4d7b5199910', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('d95131c2-a761-53b4-ba3d-a07cfe274af0', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('d95131c2-a761-53b4-ba3d-a07cfe274af0', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('9c8b520b-5432-5e10-bb42-7ff5182b7734', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('9c8b520b-5432-5e10-bb42-7ff5182b7734', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('a5db4817-045b-54c2-9f89-3e238662623b', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('a5db4817-045b-54c2-9f89-3e238662623b', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('20b7f4c1-9769-5d62-992e-2cd5582dc33a', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('a3df34f4-93a4-521d-8201-ecfc13a1b73c', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('31db6c5c-7ee7-594e-8c2c-baabc114c795', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('b7e2c892-0fcb-555f-acd6-c50feec00ef7', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('a62f9dec-5fcc-50fe-ba64-d9555cfa7e51', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('8ba44c67-6ed8-591d-9838-d8dd2fd897f0', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('8ba44c67-6ed8-591d-9838-d8dd2fd897f0', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('5ee33044-ae1e-5891-9ff8-d0edc4298db8', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('7f249571-b757-517d-be73-d8d08e8f814b', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('7204f410-1a1f-501d-956f-bc71109ef3fd', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('7204f410-1a1f-501d-956f-bc71109ef3fd', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('dc6affdc-7480-5ac7-996b-24123434a955', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('b8124e92-c42d-5e49-9d11-526d33844e56', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('b8124e92-c42d-5e49-9d11-526d33844e56', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('a77c34e6-c804-545e-9299-1ae9d12f0d58', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('a77c34e6-c804-545e-9299-1ae9d12f0d58', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('0290869b-42d2-5f43-9639-1dace398ad5e', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('0290869b-42d2-5f43-9639-1dace398ad5e', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('a084b8bb-8b2e-558a-9f40-ffd2746a88c5', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('a084b8bb-8b2e-558a-9f40-ffd2746a88c5', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('e9c4ea4f-f21a-5853-877e-f08f1076dc89', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('e9c4ea4f-f21a-5853-877e-f08f1076dc89', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('4a1ac673-7bdf-579b-8368-86ce2bd14fc1', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('4a1ac673-7bdf-579b-8368-86ce2bd14fc1', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('7b5913ab-4294-5fe9-beb4-3bd1ac6308ff', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('7b5913ab-4294-5fe9-beb4-3bd1ac6308ff', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('eede1ced-a8de-55fa-a125-f4f4291f51df', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('65641e6b-103c-5321-bf0e-644da2558dcd', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('73db2940-8502-5f88-85ef-0764876c813d', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('66a6e3f7-4268-5f21-92da-ac49085275bd', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('66a6e3f7-4268-5f21-92da-ac49085275bd', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('e1b99dc7-a20e-543c-b998-510d81a3520f', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('57164296-5b76-5795-a186-3f2bb0ac20a2', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('d6deff50-e51d-5159-bbf3-8c55837b7fec', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('edfaa381-2eeb-5eda-9d11-3b636624937f', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('edfaa381-2eeb-5eda-9d11-3b636624937f', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('73c3f593-c175-5be9-abdc-72bd73f32537', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('73c3f593-c175-5be9-abdc-72bd73f32537', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('457a5194-5e31-56e1-9fdb-f45978b7933b', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('457a5194-5e31-56e1-9fdb-f45978b7933b', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('402e3b6d-d060-50dc-a156-00309c630469', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('ed015e05-c012-5c2b-9be6-1a80c97ad4e7', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('cf8a08c4-1ea8-59b1-af81-858ba439eabb', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('9aeac66d-1124-5a8f-bac6-d28b7aeab18f', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('dfabeeb2-e27d-5ba9-9096-a200a2bfbbda', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('02aad4f3-c38e-5a38-bf14-151d7761ac50', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('b41258e3-68bd-5908-b0fa-d0b4a7e41160', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('5f618466-4948-56a3-a68b-506b87e95859', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('28ce48b9-d1b5-5509-855b-a1d7dabb6229', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('a1b5987f-0e29-5b52-a7f2-9552fd189b92', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('3cbff9c3-00a3-55b6-9223-4cd757de4b24', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('608a8f16-74a9-500d-a137-70cce3d5d719', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('a13fb304-c661-54e2-8d49-921e91439149', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('fae416a3-2323-5038-999a-e4eb5c2887e8', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('60977843-19f8-5f29-82ac-63520e44b478', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('395b03d8-dec5-5c2b-8605-35c7419de823', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('4a4ca6a1-34a1-5eae-9a99-89101a7d3ccb', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('c0eda12f-19fc-5022-8f48-bbc03a9a1d61', 'a9916536-1dd4-5369-b5fc-81c516295106');

insert into public.relation_types (id, slug, name, forward_label, reverse_label, is_symmetric, is_one_to_one, spelling_rule, description) values
  ('bef6ec8a-c630-5fb1-9425-14f50b50b3e4', 'taxonomical', 'Taxonomical', 'is a type of', 'has subtype', false, false, 'none'::public.enum_spelling_rule, 'Subtype-to-supertype hierarchy'),
  ('3a316d7c-598e-5c32-b4ff-1d5421ab4f98', 'part_whole', 'Part / Whole', 'is part of', 'contains', false, false, 'none'::public.enum_spelling_rule, 'Meronym-to-holonym composition'),
  ('5af922e3-aada-5214-98de-7f71a240ef3d', 'x_transform', 'X-Transform', 'x-derives to', 'x-derived from', false, true, 'x_transform'::public.enum_spelling_rule, 'Grammar morpheme to x-derived CVN root'),
  ('d2ee5a02-f57c-53e1-ba29-da72c6d544ea', 'complement', 'Complement', 'complements', 'complements', true, true, 'complement'::public.enum_spelling_rule, 'Complementary yin/yang pair');

insert into public.groups (id, category_id, slug, name, description, expanded_md, sort_order) values
  ('bcec33d0-aede-5278-9115-c00af619500c', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'core-arguments', 'core arguments', 'Fluid-S core clause roles.', '', 1),
  ('6f01e0d2-12d4-5daa-89cd-a635cf1a16cf', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'space-and-time', 'space & time', 'Spatiotemporal cases and anchors.', '', 2),
  ('7b09776a-fd09-57b5-b39b-13b51f9d4993', 'de115c58-c0ff-57ac-ac34-ac36689c94e7', 'reason-quartet', 'reason quartet', 'Causal, purposive, conditional, and concessive linkers.', '', 3),
  ('1579c23e-77e0-5c54-8be4-ff1ee02b19c6', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'plants', 'plants', 'Flora and edible plant parts.', '', 1),
  ('ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'animals', 'animals', 'Living fauna across habitats.', '', 2),
  ('60f75ec7-e452-5c49-92b3-2234f3d0a446', '7c0cd3a1-c097-5e7f-b211-d990890b90b3', 'body-parts', 'body parts', 'Anatomy and organs.', '', 3),
  ('27bf4b5a-1184-5d7c-b8f5-5338b2084be3', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'locomotion', 'locomotion', 'Ways of moving through space.', '', 1),
  ('9174b61a-9f66-5109-8f9b-1f4ae557479e', '64f1f63c-144e-5e94-9417-b9c435026ab6', 'forces', 'forces', 'Push, pull, attraction, and expansion.', '', 2),
  ('a405602b-1d7b-5758-b362-ed8942352a2b', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'colors', 'colors', 'Chromatic hues and shades.', '', 1),
  ('50db485c-2413-54b7-b925-f08b068d922f', '54a2dc60-804c-5fd5-8eb9-6b111b31f1fc', 'perception', 'perception', 'Senses and sensory verbs.', '', 2);

insert into public.word_groups (word_id, group_id) values
  ('ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('f9905304-747b-54fd-9be4-998c378d7fa9', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('d26c08a4-5d83-5749-8fad-738f47e47131', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('9c672140-eabf-543d-a2fd-e3819dcb379c', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('cec7e794-9af5-54fe-b86c-3ff92d4d3d83', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('6ad2f309-eebf-5f8b-9145-ec3c1b94749c', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('e0389a5f-248b-5474-9079-7791c5e29b58', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('2c3f7cad-9025-52b9-ba87-99c0483f0fdc', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('b07bbd8c-f53c-5f66-a105-19e39d7d99e0', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('722bb072-486b-5e80-b075-7cadcc3475e0', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('3cbff9c3-00a3-55b6-9223-4cd757de4b24', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('1425458b-c575-53af-9a34-9e635b74ca73', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('72887c7b-81b4-51fd-adaa-bb57e7148a5b', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('30fba48e-f47d-5ca9-a133-9fd3d52004c9', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('51c40e09-0ec5-58ca-97a4-0a887257b949', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('c91f9779-91d5-5c3d-aa01-15a17a495945', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('6d9fa77c-8938-5738-8a05-7f7e5de27739', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('282d3134-85c4-5a35-8f15-bf7c7bef34ba', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('c1d4cce4-a7e4-57f5-b0ec-29b39a3b76f2', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('deeb1e2d-794b-5501-9ac6-822648934f44', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('e4554786-aab2-5f4a-b010-2937e0413e6a', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('abe8b418-79bb-55ab-9bc4-d01d32c4c659', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('0a599e5e-1c68-5a84-8146-ea0d0b2727d5', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('aa97df9d-74b1-56b9-8c4f-124cd1fead20', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('49efc437-5d41-5098-aab6-11883cf4c616', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('4aeb28fd-df2f-5de7-bc2f-7a41af9bfc57', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('fbb90202-d4bf-55cf-84a3-a26efe5665cd', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('f9b15246-28ff-502f-8820-df70093f2703', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('78452575-731c-5512-8831-b52deaebf155', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('9271ee1b-73de-59d0-a571-3a9c49b15c6f', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('e94427e8-0817-5739-bf70-8a27544d5a16', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('bcd9d438-2363-5061-8db2-df2fa0d9eb5d', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('cf4cb950-1f05-5fcd-a821-55f106c615ed', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('74e08385-f55a-58de-a79a-b8bba9484642', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('77ce1629-9a35-55c7-b181-b03b11b694b7', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('5c5fe35b-91cf-5072-8727-3e3137377ebe', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('19fa54b3-c76a-51a0-bb1a-0fc28fce38df', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('47e392f1-7bb9-5297-bf66-b7e5bd3cdba9', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('c0f5fda9-76d0-5233-ba4f-3e8396f9afcc', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('42579d11-f5e7-59c2-b9dd-106232258f70', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('7167e208-4f6e-5dc1-a649-fa164bdb56fa', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('31286dcc-b8d1-57cf-901d-3a34ff8aac31', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('fa09e261-9130-5558-9b08-d78ec52bdb75', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('087bbeaf-a350-5a4a-9e37-c30506758797', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('9711b80d-7ada-509a-baad-887f54cb72f4', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('866b80e2-8001-5119-894a-4728c08ee6c8', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('7f249571-b757-517d-be73-d8d08e8f814b', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('7204f410-1a1f-501d-956f-bc71109ef3fd', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('dc6affdc-7480-5ac7-996b-24123434a955', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('461a1007-e61b-5d15-9bf1-c364cfbee8d8', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('124498bb-af61-57dc-8afa-40e590f9fbe2', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('b8124e92-c42d-5e49-9d11-526d33844e56', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('a77c34e6-c804-545e-9299-1ae9d12f0d58', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('0290869b-42d2-5f43-9639-1dace398ad5e', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('ab9f05eb-c69c-5418-819b-0f77f0a8ec8e', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('bfb8292f-6f09-543a-b793-67aa84576f71', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('f9edbac9-4c35-51b2-97b7-ed3272f62c58', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('a62f9dec-5fcc-50fe-ba64-d9555cfa7e51', '50db485c-2413-54b7-b925-f08b068d922f'),
  ('8ba44c67-6ed8-591d-9838-d8dd2fd897f0', '50db485c-2413-54b7-b925-f08b068d922f'),
  ('5ee33044-ae1e-5891-9ff8-d0edc4298db8', '50db485c-2413-54b7-b925-f08b068d922f'),
  ('d647a122-e4b1-5767-b156-1cf57b8b95a3', '50db485c-2413-54b7-b925-f08b068d922f'),
  ('73db2940-8502-5f88-85ef-0764876c813d', '50db485c-2413-54b7-b925-f08b068d922f');

insert into public.word_relations (id, source_word_id, target_word_id, relation_type_id) values
  ('f854e9e3-5e11-5fd9-80ed-df78e130f9d1', '6d9fa77c-8938-5738-8a05-7f7e5de27739', 'c91f9779-91d5-5c3d-aa01-15a17a495945', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('cdb32d7a-959f-5da0-a528-af67759fc269', '282d3134-85c4-5a35-8f15-bf7c7bef34ba', 'c91f9779-91d5-5c3d-aa01-15a17a495945', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('e6e4c4b4-6ab9-580d-99b2-b5eb9d7a31a8', 'c1d4cce4-a7e4-57f5-b0ec-29b39a3b76f2', 'c91f9779-91d5-5c3d-aa01-15a17a495945', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('6260ff31-a1b5-5084-ab8a-ea99761cd998', 'deeb1e2d-794b-5501-9ac6-822648934f44', 'c91f9779-91d5-5c3d-aa01-15a17a495945', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('446d2be4-2b0d-502d-81e2-6403f8e0e5da', '7204f410-1a1f-501d-956f-bc71109ef3fd', '7f249571-b757-517d-be73-d8d08e8f814b', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('1ea72f55-3d3d-5a8f-b968-572d66fcce01', 'dc6affdc-7480-5ac7-996b-24123434a955', '7f249571-b757-517d-be73-d8d08e8f814b', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('fe9f9537-a201-5135-af86-523c20aed80d', 'b8124e92-c42d-5e49-9d11-526d33844e56', '7f249571-b757-517d-be73-d8d08e8f814b', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('76ad59d3-e616-579a-8a77-8bbc73f657f6', 'a77c34e6-c804-545e-9299-1ae9d12f0d58', '7f249571-b757-517d-be73-d8d08e8f814b', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('41a8cf68-b9ca-5440-8f8c-060fa348c187', '0290869b-42d2-5f43-9639-1dace398ad5e', '7f249571-b757-517d-be73-d8d08e8f814b', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('dec0594d-c2cf-5833-8e45-6488fccadc56', '5c5fe35b-91cf-5072-8727-3e3137377ebe', '77ce1629-9a35-55c7-b181-b03b11b694b7', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('fd39f207-6736-56af-a008-a8f331633468', '19fa54b3-c76a-51a0-bb1a-0fc28fce38df', '77ce1629-9a35-55c7-b181-b03b11b694b7', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('189e27b5-78d6-543a-b2c2-0ef729b49688', '47e392f1-7bb9-5297-bf66-b7e5bd3cdba9', '77ce1629-9a35-55c7-b181-b03b11b694b7', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('672b3ada-3bc6-50fd-9b6c-2035f88e0996', 'c0f5fda9-76d0-5233-ba4f-3e8396f9afcc', '77ce1629-9a35-55c7-b181-b03b11b694b7', 'bef6ec8a-c630-5fb1-9425-14f50b50b3e4'),
  ('1a68386a-a6a9-554e-92ba-d72c557bb2ff', 'f9b15246-28ff-502f-8820-df70093f2703', 'ab01eae3-e3d7-58b2-98a8-e0d89002a856', '3a316d7c-598e-5c32-b4ff-1d5421ab4f98'),
  ('de915afb-c2d9-50e0-a777-f398b66dd952', '78452575-731c-5512-8831-b52deaebf155', 'ab01eae3-e3d7-58b2-98a8-e0d89002a856', '3a316d7c-598e-5c32-b4ff-1d5421ab4f98'),
  ('a5f37480-fddd-5658-a829-1db9d23a56f6', '9271ee1b-73de-59d0-a571-3a9c49b15c6f', 'ab01eae3-e3d7-58b2-98a8-e0d89002a856', '3a316d7c-598e-5c32-b4ff-1d5421ab4f98'),
  ('ad7feb70-b9e0-543e-bcf8-ff08aed3aa65', 'e94427e8-0817-5739-bf70-8a27544d5a16', 'ab01eae3-e3d7-58b2-98a8-e0d89002a856', '3a316d7c-598e-5c32-b4ff-1d5421ab4f98'),
  ('9f23a517-d4c5-5da2-a445-9aa3c45ff9ef', 'bcd9d438-2363-5061-8db2-df2fa0d9eb5d', 'ab01eae3-e3d7-58b2-98a8-e0d89002a856', '3a316d7c-598e-5c32-b4ff-1d5421ab4f98'),
  ('aa87f79c-c6db-5b37-80c0-acc74278ac5f', '74e08385-f55a-58de-a79a-b8bba9484642', 'ab01eae3-e3d7-58b2-98a8-e0d89002a856', '3a316d7c-598e-5c32-b4ff-1d5421ab4f98'),
  ('9ec7b9d6-cab2-56e6-95c1-316c20cac992', 'e4554786-aab2-5f4a-b010-2937e0413e6a', 'c91f9779-91d5-5c3d-aa01-15a17a495945', '3a316d7c-598e-5c32-b4ff-1d5421ab4f98'),
  ('e83f8400-00d3-52ca-8015-135472b38b79', '2c3f7cad-9025-52b9-ba87-99c0483f0fdc', 'fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('49e66818-59f3-5fa3-acb6-5a3a6ef505b5', 'fb13ed87-f68c-540b-a883-cff9236da7cd', '4bcfa034-ed4c-5dca-baee-13f4c18d9af4', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('be6612fd-6ca8-50cc-af77-66ef9b67fbce', '03b75936-fb03-568f-842f-9c77d896354d', '52838ed1-75bc-5cad-b9ba-e90c82fc711b', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('dbd61a01-700c-5e3c-8d09-a0514724d3db', '608a8f16-74a9-500d-a137-70cce3d5d719', 'a13fb304-c661-54e2-8d49-921e91439149', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('7c71d5ed-79e9-5993-b714-f1207cbae66d', '60977843-19f8-5f29-82ac-63520e44b478', '395b03d8-dec5-5c2b-8605-35c7419de823', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('8b135e75-c8de-5e4c-87bf-c5f7d53047bb', 'fa09e261-9130-5558-9b08-d78ec52bdb75', '087bbeaf-a350-5a4a-9e37-c30506758797', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('79d2be0f-a09d-5531-9014-3383692dad37', 'ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29', '1196f400-7b5a-59bb-8e35-e393d71354d5', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('0ee88f86-affc-5b62-9b3f-abcd921e9ef5', 'f9905304-747b-54fd-9be4-998c378d7fa9', '882bd172-2f3e-582b-8cee-baea488ecdce', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('e5ab1ad1-e522-5707-ac94-1306534169ba', 'c35c8d82-a4b2-5c6b-8c0e-d4a9383dbb61', '5fb8b100-8dab-554a-96c2-a208c69090c9', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('111ef370-d532-590d-9cde-70a87a1a5b6b', '5ae1311c-cbcc-5f2a-93d0-be69eaee17f8', '3ca642f4-4732-52ba-a1b4-bff49ef498f0', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('55f52947-c0dd-55f9-a3be-31ff5aac7d3c', 'dd43e401-77b2-5dd9-9b3b-b42786df66fd', '9fc04ac6-4b73-5a67-9d12-ab4092c4202b', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('a6e54f5b-a2ee-5bfe-8eb4-a62a5aa22ca8', '61ebc707-384e-5eba-83aa-0903c99e4025', '50482ce6-ef05-573c-b7d4-a620a3c13ad4', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('54541ca3-07cd-5b88-b56b-a39cbe63d757', '7f1066d7-b776-59e3-bcc3-97d6aa8717d9', '32a77849-8889-5d8f-9e4d-bde0cb6b6420', '5af922e3-aada-5214-98de-7f71a240ef3d');

insert into public.examples (id, formula_tokens, english, tokipona, ithkuil, sort_order) values
  ('46642cbe-5b98-5279-84e2-6bc8b8f87b1e', '[{"type":"word","word_id":"d7adbb2d-022d-5a20-9530-b81803c69b8b"},{"type":"word","word_id":"ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29"},{"type":"word","word_id":"aec2ff5c-5dfc-5518-a3f7-b51c7d99f371"},{"type":"word","word_id":"c35c8d82-a4b2-5c6b-8c0e-d4a9383dbb61"},{"type":"word","word_id":"950429c8-83bd-518c-b8e1-01f8694b3f18"},{"type":"word","word_id":"9c8b520b-5432-5e10-bb42-7ff5182b7734"},{"type":"word","word_id":"f9905304-747b-54fd-9be4-998c378d7fa9"},{"type":"word","word_id":"9aeac66d-1124-5a8f-bac6-d28b7aeab18f"},{"type":"word","word_id":"ed015e05-c012-5c2b-9be6-1a80c97ad4e7"},{"type":"word","word_id":"f331066d-47bd-5042-b427-c18a5e34e821"},{"type":"word","word_id":"d7adbb2d-022d-5a20-9530-b81803c69b8b"},{"type":"word","word_id":"9c672140-eabf-543d-a2fd-e3819dcb379c"}]'::jsonb, 'i gave my friend the book.', '', '', 1),
  ('41ba6ce4-4a3f-5930-b54d-6fc5dcfc9078', '[]'::jsonb, 'she ran quickly.', '', '', 2),
  ('aac8b81b-c3cc-508e-a63c-828da2084ac0', '[]'::jsonb, 'the tree is taller than the house.', '', '', 3),
  ('7c54ad54-d15b-568d-97a0-5ce8b2b49b85', '[]'::jsonb, 'i broke the cup.', '', '', 4),
  ('5643f342-c515-576f-8bc7-bc1bd1be229f', '[]'::jsonb, 'i saw a bird.', '', '', 5),
  ('61e635ec-c258-577f-b466-7a8a0217e81a', '[]'::jsonb, 'the water is cold.', '', '', 6),
  ('b6bd3dbf-6b81-57f1-93a4-3deca0677228', '[]'::jsonb, 'the river flows.', '', '', 7),
  ('10e4f2f6-3822-517f-a6ad-1aa315880acf', '[]'::jsonb, 'i think this: it will rain.', '', '', 8),
  ('af4a228f-87b8-5582-be7d-69f486bbad05', '[]'::jsonb, 'she told sam a story about the war.', '', '', 9),
  ('55a43acd-d70e-5c27-bf92-4937ba113e4a', '[]'::jsonb, 'i cooked dinner for my sister.', '', '', 10),
  ('1d917dc0-dcc9-5216-abbc-b9d390ed81e6', '[]'::jsonb, 'he signed the letter on her behalf.', '', '', 11),
  ('390d667b-6835-5dd5-aea4-7137d229bc2d', '[]'::jsonb, 'i am thinking about the journey.', '', '', 12),
  ('e39b7646-1016-50f6-84aa-c53827d2264f', '[]'::jsonb, 'i fear the dark.', '', '', 13),
  ('f4018f5c-da18-5ccf-bd49-9c22336bd0ec', '[]'::jsonb, 'i am cold.', '', '', 14),
  ('044b7787-4cd4-5e0a-bb96-7422ccdb5b88', '[]'::jsonb, 'the water is in the cup.', '', '', 15),
  ('b208b8db-0aba-5e17-9665-9700689ac327', '[]'::jsonb, 'we met at noon.', '', '', 16),
  ('12e9805c-0bc2-587c-8578-e89a401cac47', '[]'::jsonb, 'she cooked. meanwhile, i cleaned.', '', '', 17),
  ('1d95b18d-f527-568b-82b1-034a9f7d31ef', '[]'::jsonb, 'we walked for five kilometers.', '', '', 18),
  ('e682c5ff-729f-57d8-92c3-d007493c8fda', '[]'::jsonb, 'i slept for three hours.', '', '', 19),
  ('26c5fec5-63f4-591e-9345-ee119550c477', '[]'::jsonb, 'she walked from the house to the river.', '', '', 20),
  ('4a961e39-f3d0-54c4-b694-a44aa9912575', '[]'::jsonb, 'i have worked here since dawn.', '', '', 21),
  ('190e7b92-6252-5f14-9929-47947ebab656', '[]'::jsonb, 'the ice melted from a solid into water.', '', '', 22),
  ('72ece87f-330d-5460-8857-ebfa69978b72', '[]'::jsonb, 'the rain stopped. after that, we went outside.', '', '', 23),
  ('6691d074-6510-573e-99fd-a966339612c5', '[]'::jsonb, 'she shouted toward the valley.', '', '', 24),
  ('d5708e4c-788d-5161-b333-2c7635d3d9f2', '[]'::jsonb, 'i read until midnight.', '', '', 25),
  ('375fabec-2964-57fb-aa6d-aaf9d05fda98', '[]'::jsonb, 'i sold the book for five coins.', '', '', 26),
  ('2af5867c-b793-55ba-9fa2-087b7518b611', '[]'::jsonb, 'the sun rose. until then, we waited.', '', '', 27),
  ('41934d57-62ea-5926-a6ba-d8c67c458536', '[]'::jsonb, 'we walked through the forest.', '', '', 28),
  ('d11dddf0-6d78-5191-9b35-0aa22554b25e', '[]'::jsonb, 'she sent the message by mail.', '', '', 29),
  ('788b1e46-76c8-51e7-9f16-10a51dc1c884', '[]'::jsonb, 'she ran like a deer.', '', '', 30),
  ('37586e3b-ea9c-5de7-b2ce-513650c7caaa', '[]'::jsonb, 'i cut the bread with a knife.', '', '', 31),
  ('5607db84-a840-5b9e-bdbe-b2f21c39b783', '[]'::jsonb, 'we solved the problem using math.', '', '', 32),
  ('ef573f1e-24c5-51e4-8b4d-382a1aa2761b', '[]'::jsonb, 'i walked with my friend.', '', '', 33),
  ('42e4aa76-b531-5928-bc58-7d5fde899139', '[]'::jsonb, 'i drink tea with milk.', '', '', 34),
  ('578cefc1-87d2-5753-a041-20c7bad7572a', '[]'::jsonb, 'we traveled without a map.', '', '', 35),
  ('c47e1caf-66a3-56dd-bf04-f92c14094351', '[]'::jsonb, 'everyone came except sam.', '', '', 36),
  ('5c323e84-314e-5d7b-8ca7-abed24e01dec', '[]'::jsonb, 'we stayed inside because of the rain.', '', '', 37),
  ('5285ab51-bfea-57c7-aea7-aa5fbff7a2e3', '[]'::jsonb, 'i thanked her for the help.', '', '', 38),
  ('403e60af-ffc9-57ca-b87e-527a4d203214', '[]'::jsonb, 'it rained. therefore, we stayed inside.', '', '', 39),
  ('ad5dbe53-43d0-54a0-9d98-c6a16221adb2', '[]'::jsonb, 'we went out for food.', '', '', 40),
  ('decd32e7-3239-586e-9615-71ac2df478d8', '[]'::jsonb, 'we need food. for that purpose, we went out.', '', '', 41),
  ('8c49f2e0-d1a1-58f0-966d-18b88b8aa1d3', '[]'::jsonb, 'in case of rain, we stay inside.', '', '', 42),
  ('17029870-6b98-5497-88ee-90c06391d2f5', '[]'::jsonb, 'it might rain. if so, we stay inside.', '', '', 43),
  ('8d879ac8-5c9a-54dc-afa0-cdeae4fd598c', '[]'::jsonb, 'we went out despite the rain.', '', '', 44),
  ('b7752557-6b1a-57e7-80a3-5264dd018281', '[]'::jsonb, 'it rained hard. however, we went out.', '', '', 45),
  ('0e4241ba-d7a8-57c7-b94e-9d8313e25f2d', '[]'::jsonb, 'sam, come here.', '', '', 46),
  ('4f4c0589-8540-5134-b10b-e5746750e8f6', '[]'::jsonb, 'sadly, the train left.', '', '', 47),
  ('550ee517-2f23-5e09-8749-7d2ac53e154a', '[]'::jsonb, 'strangely, the door was open.', '', '', 48),
  ('ee2970b6-a5cd-5c05-b027-d4dc680073ae', '[]'::jsonb, 'she works as a doctor.', '', '', 49),
  ('c0b31ec1-a653-51a3-b55a-8e880f102cfd', '[]'::jsonb, 'as a child, i lived near the sea.', '', '', 50),
  ('4b3a3fa9-21be-5728-9045-209ab9daf2f4', '[]'::jsonb, 'to me, it is cold.', '', '', 51),
  ('bc943345-93fb-5355-93ca-bcf31e53a582', '[]'::jsonb, 'in terms of cost, it is cheap.', '', '', 52),
  ('397c1f17-3095-5d38-a1c0-6b8721b3b75f', '[]'::jsonb, 'i drank tea instead of coffee.', '', '', 53),
  ('a4070f46-2437-54b5-9f32-9b4d6658693c', '[]'::jsonb, 'we could walk. instead of that, let us rest.', '', '', 54),
  ('c7c2a0ba-a750-5e94-9768-0da5df4da543', '[]'::jsonb, 'the lamp runs on oil.', '', '', 55),
  ('34ab1b2d-e970-54ee-a59f-745ee45f9497', '[]'::jsonb, 'she baked bread using flour.', '', '', 56),
  ('e0e94ca7-937b-5c57-8430-2323bdd4a2c8', '[]'::jsonb, 'i wrote the essay spending two hours.', '', '', 57),
  ('ecfef249-40d1-5775-b5fe-1e3f86a0f6cb', '[]'::jsonb, 'i bought bread for five coins.', '', '', 58),
  ('cbf38ed3-d8e7-5fd8-986a-62a9d6ca9f55', '[]'::jsonb, 'koalas survive on leaves.', '', '', 59),
  ('89912f9c-2725-5d2a-a18b-9f1c073661c4', '[]'::jsonb, 'i looked at a bird.', '', '', 60),
  ('700da99b-b817-5f51-84f5-3e30a8b7c592', '[]'::jsonb, 'i traded a coat for a hat.', '', '', 61);

insert into public.example_groups (example_id, group_id) values
  ('46642cbe-5b98-5279-84e2-6bc8b8f87b1e', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('41ba6ce4-4a3f-5930-b54d-6fc5dcfc9078', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('aac8b81b-c3cc-508e-a63c-828da2084ac0', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('7c54ad54-d15b-568d-97a0-5ce8b2b49b85', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('5643f342-c515-576f-8bc7-bc1bd1be229f', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('044b7787-4cd4-5e0a-bb96-7422ccdb5b88', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('b208b8db-0aba-5e17-9665-9700689ac327', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('26c5fec5-63f4-591e-9345-ee119550c477', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('41934d57-62ea-5926-a6ba-d8c67c458536', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('5c323e84-314e-5d7b-8ca7-abed24e01dec', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('ad5dbe53-43d0-54a0-9d98-c6a16221adb2', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('8c49f2e0-d1a1-58f0-966d-18b88b8aa1d3', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('8d879ac8-5c9a-54dc-afa0-cdeae4fd598c', '7b09776a-fd09-57b5-b39b-13b51f9d4993') on conflict do nothing;

insert into public.word_examples (id, word_id, example_id, highlight) values
  ('fe595b72-2370-5986-b7f8-21df602a9f91', 'ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29', '46642cbe-5b98-5279-84e2-6bc8b8f87b1e', 'case.nominative.agent'),
  ('1797c618-0dd8-57c3-8894-55b4c301853b', 'ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29', '41ba6ce4-4a3f-5930-b54d-6fc5dcfc9078', 'case.nominative.actor'),
  ('ba10249d-f631-503e-8ddc-d1a799fdde97', 'ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29', 'aac8b81b-c3cc-508e-a63c-828da2084ac0', 'case.nominative.comparee'),
  ('4f9294fc-bf11-58ca-81c0-b2f854ad01c0', 'f9905304-747b-54fd-9be4-998c378d7fa9', '7c54ad54-d15b-568d-97a0-5ce8b2b49b85', 'case.accusative.patient'),
  ('7b65f2b4-9345-5f92-adc7-66e891fe9340', 'f9905304-747b-54fd-9be4-998c378d7fa9', '46642cbe-5b98-5279-84e2-6bc8b8f87b1e', 'case.accusative.theme.transferred'),
  ('cccb0c76-6252-5aab-af99-938758bbeb29', 'f9905304-747b-54fd-9be4-998c378d7fa9', '5643f342-c515-576f-8bc7-bc1bd1be229f', 'case.accusative.theme.stimulus'),
  ('470e8673-093f-53b0-8c8d-cbe441839d88', 'f9905304-747b-54fd-9be4-998c378d7fa9', '61e635ec-c258-577f-b466-7a8a0217e81a', 'case.accusative.subject.stative'),
  ('705be4e0-5b06-5202-bc69-00c781ad6e4a', 'f9905304-747b-54fd-9be4-998c378d7fa9', 'b6bd3dbf-6b81-57f1-93a4-3deca0677228', 'case.accusative.subject.process'),
  ('b2fdf146-f9b7-56ef-8823-c8696c4439e0', 'f9905304-747b-54fd-9be4-998c378d7fa9', 'aac8b81b-c3cc-508e-a63c-828da2084ac0', 'case.accusative.standard'),
  ('8db6f254-75ab-5fb4-8e2c-1e92fbee76c7', 'f9905304-747b-54fd-9be4-998c378d7fa9', '10e4f2f6-3822-517f-a6ad-1aa315880acf', 'case.accusative.clause.object'),
  ('309838a5-98f6-530b-98dd-51db962d7cd1', '9c672140-eabf-543d-a2fd-e3819dcb379c', '46642cbe-5b98-5279-84e2-6bc8b8f87b1e', 'case.recipient.transfer'),
  ('0d0a78a5-bca1-502a-9d7a-0766e3eea911', '9c672140-eabf-543d-a2fd-e3819dcb379c', 'af4a228f-87b8-5582-be7d-69f486bbad05', 'case.recipient.communication'),
  ('89526807-c251-53f1-bc9e-e505caf2e753', 'cec7e794-9af5-54fe-b86c-3ff92d4d3d83', '55a43acd-d70e-5c27-bf92-4937ba113e4a', 'case.beneficiary.benefit'),
  ('640a4770-ac07-58b2-a3ec-653e32de22ed', 'cec7e794-9af5-54fe-b86c-3ff92d4d3d83', '1d917dc0-dcc9-5216-abbc-b9d390ed81e6', 'case.beneficiary.proxy'),
  ('7d951b4e-0e5c-51f0-a5ae-b35eb274d5ca', '6ad2f309-eebf-5f8b-9145-ec3c1b94749c', 'af4a228f-87b8-5582-be7d-69f486bbad05', 'case.topic.discourse'),
  ('6af3d7e8-662c-58f5-9932-94bb87358c85', '6ad2f309-eebf-5f8b-9145-ec3c1b94749c', '390d667b-6835-5dd5-aea4-7137d229bc2d', 'case.topic.cognition'),
  ('50f9973b-fb6e-57c8-8f41-66dbf118d7c9', 'd26c08a4-5d83-5749-8fad-738f47e47131', '5643f342-c515-576f-8bc7-bc1bd1be229f', 'case.experiencer.perception'),
  ('85d44029-e4a7-5476-bfd9-a8b71f38d167', 'd26c08a4-5d83-5749-8fad-738f47e47131', 'e39b7646-1016-50f6-84aa-c53827d2264f', 'case.experiencer.emotion'),
  ('29b5e450-18cc-58ab-8453-1154461be4a8', 'd26c08a4-5d83-5749-8fad-738f47e47131', 'f4018f5c-da18-5ccf-bd49-9c22336bd0ec', 'case.experiencer.sensation'),
  ('c79cf9ed-5a15-5d75-ad10-aaf8c059267f', 'e0389a5f-248b-5474-9079-7791c5e29b58', '044b7787-4cd4-5e0a-bb96-7422ccdb5b88', 'case.locative.spatial'),
  ('98250d17-f12b-57d4-bb0d-a730c2709e6a', 'e0389a5f-248b-5474-9079-7791c5e29b58', 'b208b8db-0aba-5e17-9665-9700689ac327', 'case.locative.temporal'),
  ('50fc4794-6d8a-566d-bc51-00f8dbb3dd0e', 'e0389a5f-248b-5474-9079-7791c5e29b58', '12e9805c-0bc2-587c-8578-e89a401cac47', 'case.locative.discourse.concurrent'),
  ('8fadeb69-10d3-5ce6-8105-db1dd08438c5', 'b07bbd8c-f53c-5f66-a105-19e39d7d99e0', '1d95b18d-f527-568b-82b1-034a9f7d31ef', 'case.extent.spatial'),
  ('f4bd4f6e-5f4f-582c-a1e0-1daa2576da44', 'b07bbd8c-f53c-5f66-a105-19e39d7d99e0', 'e682c5ff-729f-57d8-92c3-d007493c8fda', 'case.extent.temporal'),
  ('e4522300-d64d-5556-9ca8-053951b7863f', '2c3f7cad-9025-52b9-ba87-99c0483f0fdc', '26c5fec5-63f4-591e-9345-ee119550c477', 'case.ablative.spatial.origin'),
  ('f2f0e5ee-bf62-590a-a1cc-9d230562aaca', '2c3f7cad-9025-52b9-ba87-99c0483f0fdc', '4a961e39-f3d0-54c4-b694-a44aa9912575', 'case.ablative.temporal.start'),
  ('6d665e0c-0cf4-5e7e-933b-831cc0b16617', '2c3f7cad-9025-52b9-ba87-99c0483f0fdc', '190e7b92-6252-5f14-9929-47947ebab656', 'case.ablative.state.origin'),
  ('25d70eb7-7447-584a-a768-f1240e49504f', '2c3f7cad-9025-52b9-ba87-99c0483f0fdc', '72ece87f-330d-5460-8857-ebfa69978b72', 'case.ablative.discourse.sequence'),
  ('ded719e3-f2a8-5e7e-b06a-159a8b5cb3c5', 'fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', '26c5fec5-63f4-591e-9345-ee119550c477', 'case.allative.spatial.destination'),
  ('84014aca-35eb-5510-abbf-8c0b8a2724d7', 'fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', '6691d074-6510-573e-99fd-a966339612c5', 'case.allative.spatial.direction'),
  ('e336b6f3-b691-5f4e-aca3-e2c807dece79', 'fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', 'd5708e4c-788d-5161-b333-2c7635d3d9f2', 'case.allative.temporal.end'),
  ('cb7ed26e-9b41-5bc3-b964-ccd2eb63bbf8', 'fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', '190e7b92-6252-5f14-9929-47947ebab656', 'case.allative.state.result'),
  ('70fe43f0-f708-577c-8825-15a6a6c6c887', 'fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', '375fabec-2964-57fb-aa6d-aaf9d05fda98', 'case.allative.exchange.gain'),
  ('72e1db9b-1ab9-56e8-993e-513d0f14be6c', 'fcc06d9e-d7e1-5887-aeb3-819f1ab98bb7', '2af5867c-b793-55ba-9fa2-087b7518b611', 'case.allative.discourse.endpoint'),
  ('f2180530-ce3d-5ed9-ba04-108b51abf70c', '722bb072-486b-5e80-b075-7cadcc3475e0', '41934d57-62ea-5926-a6ba-d8c67c458536', 'case.perlative.spatial.path'),
  ('365f2993-0e5e-5cea-bc85-10a277f6b83a', '722bb072-486b-5e80-b075-7cadcc3475e0', 'd11dddf0-6d78-5191-9b35-0aa22554b25e', 'case.perlative.channel'),
  ('f97a239d-82ae-5fe0-bab4-d2491747687b', 'd8307498-d388-576a-8855-b97e3f662141', '41ba6ce4-4a3f-5930-b54d-6fc5dcfc9078', 'case.manner.quality'),
  ('c25d1f8c-59ef-5613-a69d-f79f9a535def', 'd8307498-d388-576a-8855-b97e3f662141', '788b1e46-76c8-51e7-9f16-10a51dc1c884', 'case.manner.similative'),
  ('c870a5c1-2f7b-5552-8d8b-03d2384ef2fa', '6bc72f46-f5b7-57b9-b748-794a5d858ac7', '37586e3b-ea9c-5de7-b2ce-513650c7caaa', 'case.instrumental.tool'),
  ('ee1d3085-d1ba-509a-9480-a81685c8127a', '6bc72f46-f5b7-57b9-b748-794a5d858ac7', '5607db84-a840-5b9e-bdbe-b2f21c39b783', 'case.instrumental.means'),
  ('a4937b8e-ded7-5c20-a5b1-21a93db018cf', 'fb13ed87-f68c-540b-a883-cff9236da7cd', 'ef573f1e-24c5-51e4-8b4d-382a1aa2761b', 'case.comitative.companion'),
  ('1828b3bd-bcfc-5d4f-84e9-eeec7d96fdbe', 'fb13ed87-f68c-540b-a883-cff9236da7cd', '42e4aa76-b531-5928-bc58-7d5fde899139', 'case.comitative.accompaniment'),
  ('d301051a-c378-5363-9c31-1d95c0828d56', '4bcfa034-ed4c-5dca-baee-13f4c18d9af4', '578cefc1-87d2-5753-a041-20c7bad7572a', 'case.abessive.absence'),
  ('0c153565-57c5-545e-8bbe-3f26fb12c6ad', '4bcfa034-ed4c-5dca-baee-13f4c18d9af4', 'c47e1caf-66a3-56dd-bf04-f92c14094351', 'case.abessive.exclusory'),
  ('82f32c2c-ba8f-5253-9676-ad9aa0c749ae', '1425458b-c575-53af-9a34-9e635b74ca73', '5c323e84-314e-5d7b-8ca7-abed24e01dec', 'case.causal.cause'),
  ('9b3a362d-7f94-5774-8733-6d2950da6bac', '1425458b-c575-53af-9a34-9e635b74ca73', '5285ab51-bfea-57c7-aea7-aa5fbff7a2e3', 'case.causal.reciprocity'),
  ('def8ead1-01ba-5cb2-8b99-f8d0f5d305a3', '1425458b-c575-53af-9a34-9e635b74ca73', '403e60af-ffc9-57ca-b87e-527a4d203214', 'case.causal.discourse.consequence'),
  ('5e089f78-c211-59bc-94b1-713474076354', '72887c7b-81b4-51fd-adaa-bb57e7148a5b', 'ad5dbe53-43d0-54a0-9d98-c6a16221adb2', 'case.purposive.goal'),
  ('89988582-fecf-508d-b13a-04e8dd691f2d', '72887c7b-81b4-51fd-adaa-bb57e7148a5b', 'decd32e7-3239-586e-9615-71ac2df478d8', 'case.purposive.discourse.purpose'),
  ('a8b654ad-3518-57c6-b956-df0c02322244', '30fba48e-f47d-5ca9-a133-9fd3d52004c9', '8c49f2e0-d1a1-58f0-966d-18b88b8aa1d3', 'case.conditional.condition'),
  ('8363610a-ff94-5cb2-adb6-0e5e48e4ce19', '30fba48e-f47d-5ca9-a133-9fd3d52004c9', '17029870-6b98-5497-88ee-90c06391d2f5', 'case.conditional.discourse.condition'),
  ('30d85bfd-57b5-5792-8e2d-c7966d29ec73', '51c40e09-0ec5-58ca-97a4-0a887257b949', '8d879ac8-5c9a-54dc-afa0-cdeae4fd598c', 'case.concessive.obstacle'),
  ('d1d624fb-03a7-5b08-9300-e21b50a87b4e', '51c40e09-0ec5-58ca-97a4-0a887257b949', 'b7752557-6b1a-57e7-80a3-5264dd018281', 'case.concessive.discourse.contrast'),
  ('b9132d76-3858-5eb3-a80e-22387e439e63', '0a8e3c90-7299-522e-b70c-589105be4abb', '0e4241ba-d7a8-57c7-b94e-9d8313e25f2d', 'case.vocative.address'),
  ('fa1c413f-e455-536c-b1d4-3474aa7f5bff', 'c37053f7-8356-55ac-bcf0-738648207183', '4f4c0589-8540-5134-b10b-e5746750e8f6', 'case.affective.attitude'),
  ('4ae22baa-1090-549b-8d5e-284a0fee7ce2', '1ab4e85c-19e4-5fc7-b509-8f8bff3e6501', '550ee517-2f23-5e09-8749-7d2ac53e154a', 'case.assessive.evaluation'),
  ('393ededc-e53d-5ce5-8a91-f7ade3bef6fe', '0fd2286b-9807-5c0a-a902-cbffea0643ae', 'ee2970b6-a5cd-5c05-b027-d4dc680073ae', 'case.essive.capacity'),
  ('f5e97c8f-e6b4-5552-a532-928a93b27a86', '0fd2286b-9807-5c0a-a902-cbffea0643ae', 'c0b31ec1-a653-51a3-b55a-8e880f102cfd', 'case.essive.stage'),
  ('21b3341d-5ac0-554f-9f3f-ffa6d0253d19', '4b355768-f6b4-56d2-bd6b-5bf0f20980b3', '4b3a3fa9-21be-5728-9045-209ab9daf2f4', 'case.perspective.viewpoint'),
  ('dcd785f5-d01e-5cfb-897b-f907874c4b08', '4b355768-f6b4-56d2-bd6b-5bf0f20980b3', 'bc943345-93fb-5355-93ca-bcf31e53a582', 'case.perspective.domain'),
  ('505bc267-186a-5789-9df0-610ec19b4077', '21fa1e18-cfa2-5b3e-a005-69d99716c4f8', '397c1f17-3095-5d38-a1c0-6b8721b3b75f', 'case.substitutive.replacement'),
  ('c2ac2e46-cd23-5f91-93c9-7ba18c4d0481', '21fa1e18-cfa2-5b3e-a005-69d99716c4f8', 'a4070f46-2437-54b5-9f32-9b4d6658693c', 'case.substitutive.discourse.alternative'),
  ('b9b0e7d3-a904-502e-8834-301af39865c2', '546adef8-caa8-5ba4-b039-11d9b2c6b56d', 'c7c2a0ba-a750-5e94-9768-0da5df4da543', 'case.consumptive.fuel'),
  ('cbd901a2-418e-5daf-b666-6b01364942b8', '546adef8-caa8-5ba4-b039-11d9b2c6b56d', '34ab1b2d-e970-54ee-a59f-745ee45f9497', 'case.consumptive.material'),
  ('f5dab7b9-d3ed-5e95-b535-4a00c1618ea2', '546adef8-caa8-5ba4-b039-11d9b2c6b56d', 'e0e94ca7-937b-5c57-8430-2323bdd4a2c8', 'case.consumptive.expenditure'),
  ('50134a63-fd1d-5e58-930f-e89616fd93e5', '546adef8-caa8-5ba4-b039-11d9b2c6b56d', 'ecfef249-40d1-5775-b5fe-1e3f86a0f6cb', 'case.consumptive.trade.away'),
  ('216e4b40-6ce5-5e5e-b6f2-09b986fd9971', '546adef8-caa8-5ba4-b039-11d9b2c6b56d', 'cbf38ed3-d8e7-5fd8-986a-62a9d6ca9f55', 'case.consumptive.sustenance'),
  ('a628ee74-c932-5f33-9253-9d0b321084f6', 'ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29', '89912f9c-2725-5d2a-a18b-9f1c073661c4', 'case.nominative.agent'),
  ('bfc2128e-0c6e-587c-97e6-5d743e45198d', 'f9905304-747b-54fd-9be4-998c378d7fa9', '89912f9c-2725-5d2a-a18b-9f1c073661c4', 'case.accusative.theme.stimulus'),
  ('e6d36269-7cab-5f34-9f13-f5d0ac75f31a', 'ac5f7bb3-4d56-55b1-ad4d-1073d25dfb29', '700da99b-b817-5f51-84f5-3e30a8b7c592', 'case.nominative.agent'),
  ('fe4ac432-6949-5f00-ad8a-9993943d885a', 'f9905304-747b-54fd-9be4-998c378d7fa9', '700da99b-b817-5f51-84f5-3e30a8b7c592', 'case.accusative.theme.transferred'),
  ('72cf8b7f-992a-59eb-9dab-7ca00b10dbf2', '546adef8-caa8-5ba4-b039-11d9b2c6b56d', '700da99b-b817-5f51-84f5-3e30a8b7c592', 'case.consumptive.trade.away') on conflict do nothing;

insert into public.pages (id, slug, title, body_md, sort_order) values
  ('8b47e09f-cdce-5543-a78b-0b8c6d1abc68', 'about', 'about', 'todo', 1),
  ('52e4d411-b38b-5502-85f1-8cb4efe06ccc', 'structural-overview', 'structural overview', 'todo', 2),
  ('3d65a26d-80f9-5a68-9943-b49e25c0a4f0', 'sounds-and-writing', 'sounds and writing', 'todo', 3);

commit;
