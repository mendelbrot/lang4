-- Auto-generated seed from app/data/ (batched multi-row INSERTs)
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
  ('c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'case', 'case', 'function'::public.enum_category_type, 'VN'::public.enum_syllable_shape, 1, 'case, semantic roles (word-final VC on nouns)', 'word-final vc suffixes attached to nominal stems (`noun-op`) to declare their semantic or pragmatic role in the clause. because lexical roots have no inherent part of speech, closing a stem with a `c1.01` suffix is what turns it into a noun phrase and anchors it to the predicate.

the 26 cases divide into six functional groups:

- core arguments (fluid-s alignment): nominative (`:word[nominative case]{id="e25a4cb8-2be1-5255-b5ec-577a4fa81228"}`) for volitional agents and comparees, accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) for patients, themes, non-volitional stative or process subjects, and standards of comparison, experiencer (`:word[experiencer case]{id="21fde7d2-0cba-5d69-8158-145255ec887b"}`) for conscious perceivers and mental or sensory state holders, recipient (`:word[recipient case]{id="385c3f78-c09a-587b-9c5e-393314e9abd4"}`), beneficiary (`:word[beneficiary case]{id="bf8b909b-6216-5097-bf8b-ba4df8eee5de"}`), and topic (`:word[topic case]{id="a566ed99-f049-5673-9275-8022e5d6d42f"}`).
- space, time, and path: locative (`:word[locative case]{id="9b70fb83-02e9-52b7-af62-981e060dc544"}`), ablative (`:word[ablative case]{id="352693c2-013f-5a0f-a91f-064199682539"}`), allative (`:word[allative case]{id="dc223dd5-2e74-55be-b59f-a7de7a1b1f87"}`), extent (`:word[extent case]{id="2ab47e9d-2024-58ee-8e3b-5d6af200d2bc"}`), and perlative (`:word[perlative case]{id="f5f0915f-02b4-5c1c-a0c4-2f69cd159b80"}`).
- manner, means, accompaniment, and resource: manner and similative (`:word[manner case]{id="fb3c837d-e263-5faf-8019-164645838de1"}`), instrumental (`:word[instrumental case]{id="f849d7a9-f3fb-566b-aa1b-18f549e839e5"}`) for reusable tools, comitative (`:word[comitative case]{id="0704a540-981a-543d-af58-728900b40b55"}`), abessive and exclusory (`:word[abessive case]{id="0f6a134e-7518-5826-9275-bdb156416b94"}`), and consumptive (`:word[consumptive case]{id="116cea31-d265-5ff6-a627-283fb136a6e6"}`) for depletable resources spent or traded away.
- reason and contingency quartet: causal (`:word[causal case]{id="42a29063-dd2a-5ca8-be66-1e70c5d1f7a7"}`), purposive (`:word[purposive case]{id="c64aed9d-3431-52b4-9c2f-0f739f3e8620"}`), conditional (`:word[conditional case]{id="14e65695-8cc1-50e5-a3b3-9bc2122425b7"}`), and concessive (`:word[concessive case]{id="e1a0f16f-f9f5-5853-a31d-8d762a4d0f79"}`). these pair directly with discourse pointers (`c1.07`) to replace nested subclauses.
- relational and framing roles: essive (`:word[essive case]{id="7d9a1298-5cb4-5b30-a7c3-6d2b6d7b98a5"}`), perspective (`:word[perspective case]{id="32b375f6-ab7f-513b-99a3-7860f73f9f0e"}`), and substitutive (`:word[substitutive case]{id="7404e554-1427-5105-8610-83f544a88426"}`).
- discourse and speaker stance: vocative (`:word[vocative case]{id="dab5a9d8-ea39-5dee-861f-e4b8b4ed3ba9"}`), affective (`:word[affective case]{id="98980b3b-3780-5f18-99f5-2ae5cbbf3900"}`) for the speaker''s emotional attitude, and assessive (`:word[assessive case]{id="cef6c3ff-f84c-5791-a616-f7ce11e7d0fb"}`) for the speaker''s evaluative judgment.'),
  ('b163d375-243d-54af-9586-0b496edb799b', 'valency', 'valency', 'function'::public.enum_category_type, 'VN'::public.enum_syllable_shape, 2, 'verb transitivity, voice (word-final VC on verbs)', 'word-final vc suffixes attached to predicate stems (`verb-op`) to turn any stem into a clause verb and specify how many core arguments it takes and how action flows between them.

rather than relying on a standalone copula, `c1.02` distinguishes intransitive processes (`:word[intransitive process]{id="1e02cd4e-038b-5ff4-b63d-29a6e32888ec"}`), intransitive states or classifications (`:word[intransitive state]{id="949b658f-1601-538a-b807-f2ee7a25d4a9"}`), transitive or causative actions on an accusative object (`:word[transitive]{id="6adf6378-e3a0-5205-b6c0-b9c068de4e7f"}`), and comparative predicates (`:word[comparative]{key="ak"}`), which pair an `:word[nominative case]{id="e25a4cb8-2be1-5255-b5ec-577a4fa81228"}` comparee against an `:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}` standard using a `c1.10` degree marker on the parameter stem. reflexive (`:word[reflexive]{id="1f7bcd8d-f217-5ce3-b11f-43baeb20c646"}`) and reciprocal (`:word[reciprocal]{id="d63d7813-f24b-5198-9c1b-7ef667951e00"}`) voices handle self-directed and mutual actions.'),
  ('26eb3447-0908-5d0e-89bb-494ff5e8925e', 'comparative', 'comparative', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 3, 'comparative predicates and degree comparison markers', ''),
  ('62acc737-65b5-5f27-a264-e912ede991dd', 'aspect', 'aspect', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 4, 'internal event structure, boundedness, and temporal contour (verb/clause suffix)', 'optional cv suffixes (`verb-op`, or stem-internal for compositional participles) that locate an event in time and describe its internal temporal shape.

the category combines two complementary temporal axes:

- tense (rank 1): past (`:word[past tense]{key="gu"}`), present (`:word[present tense]{key="nu"}`), and future (`:word[future tense]{key="ye"}`), anchoring the event relative to reference or speech time.
- aspect (rank 2): perfective (`:word[perfective aspect]{id="ff772b30-b51e-5e7b-8aab-3bd906131af8"}`) for bounded wholes, imperfective (`:word[imperfective aspect]{id="813ae1bd-04ef-5590-83a6-43b14869698f"}`) for open-ended situations, progressive (`:word[progressive aspect]{id="ccd68f85-2a3e-5294-afac-ddbc0b128c41"}`) for actions actively underway at reference time, and habitual (`:word[habitual aspect]{id="6a93beac-a160-52c5-a494-dd81969dd57b"}`) for regular routines.

unmarked clauses leave tense and aspect open to context.'),
  ('c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'modality', 'modality', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 5, 'desire, ability, obligation, necessity (verb/clause suffix)', 'optional cv suffixes (`verb-op`, or stem-internal for compositional participles) expressing volition, capability, obligation, possibility, or hypothetical framing toward an event.

the nine modalities span three semantic domains:

- volition and dynamic capability: desire (`:word[desire modality]{id="04690834-8b03-54ff-85a6-0534bf474d19"}`) and ability (`:word[ability modality]{id="abfd70a5-fe5d-5412-9464-9b46ce19ad71"}`).
- deontic force: necessity (`:word[necessity modality]{id="27807bc3-a96c-5e8f-830a-a4dd59a49de7"}`), social or moral obligation (`:word[obligation modality]{id="b7b051fe-de43-504a-a6d6-f3fdc017b42e"}`), advisability (`:word[advisability modality]{id="5b10ec34-7e96-5e94-b209-b96cd7ccf484"}`), and permission (`:word[permission modality]{id="fdafd9cb-7736-5241-b95e-7ca7e0d7cfee"}`).
- epistemic and irrealis framing: prediction (`:word[prediction modality]{id="ef9346ab-edeb-5531-936c-52dc3938c99d"}`), possibility (`:word[possibility modality]{id="9540b220-92bd-56ed-9cd4-841fb08624d3"}`), and hypothetical or counterfactual (`:word[hypothetical modality]{id="91030546-ebbd-57a3-918f-bfd084c96f66"}`).'),
  ('9357bc78-6071-5853-9183-f51c0de9d6e7', 'evidential', 'evidential', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 6, 'information source (verb/clause suffix)', 'optional cv suffixes (`verb-op`) declaring how the speaker knows the information asserted in the clause. unmarked clauses omit source specification.

the seven evidentials divide epistemic territory into three branches:

- firsthand knowledge: direct sensory observation (`:word[direct evidential]{id="01a140e3-0b35-573f-9265-5902fb7bdc37"}`) in the present or recent past, older or fallible personal memory (`:word[memory evidential]{id="4456cb3d-08b9-5a9f-a6e1-60295deaa2b8"}`), and experiential or lived-through internal knowledge (`:word[experiential evidential]{id="00646ae3-7091-558c-a29c-e24c48539d55"}`).
- indirect knowledge: inference from observable clues (`:word[inferential evidential]{id="5c18ca44-f9a2-5eed-b57e-d272206537e0"}`) and tacit intuition or felt sense (`:word[intuitive evidential]{id="ae85dc98-0c34-5014-9ca3-be9dd6f30012"}`).
- secondhand knowledge: informal spoken report or hearsay (`:word[reportative evidential]{id="cc22254d-f39d-511f-9ff3-3195077d7c90"}`) and trusted expertise, reputable sources, or established common knowledge (`:word[authoritative evidential]{id="35e2e2a0-98ec-5667-8dcd-2863578ad0bb"}`).

evidentials strictly encode information source; emotional reaction and evaluative skepticism are kept orthogonal in `c1.01` (`:word[affective case]{id="98980b3b-3780-5f18-99f5-2ae5cbbf3900"}` affective and `:word[assessive case]{id="cef6c3ff-f84c-5791-a616-f7ce11e7d0fb"}` assessive).'),
  ('17e89a2e-f11b-59e4-8665-105b7a29b969', 'mood', 'mood', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 7, 'speech acts, questions, commands, interactionals (clause/standalone)', 'cv markers that govern the illocutionary force of a clause or manage live conversational turn-taking. declarative statements are unmarked.

the eight elements split into two syntactic behaviors:

- clause-attaching speech acts: imperative and hortative (`:word[imperative mood]{id="2b12bb5a-78db-5138-9244-f04ce0861f83"}`), prohibitive (`:word[prohibitive mood]{id="b74f6091-162f-50c7-8101-a8ef31919fbd"}`), polar yes/no question (`:word[polar question]{id="1d29ff39-6f67-568d-afb5-871b938d2bf2"}`), and content question (`:word[content question]{id="81326007-b85c-5d13-85dc-d32d36b6692d"}`, pairing with the interrogative pronoun `:word[interrogative pronoun]{id="10a6bf38-7e44-5c9e-a514-30aa47d349d3"}` in `c1.07`).
- standalone conversational interactionals: affirmative (`:word[affirmative]{id="08ef4a42-b227-52e3-b5f6-7e10b151b9ae"}`), negative (`:word[negative]{id="dd7679be-81da-50a3-9b5a-db05351b2a45"}`), social greeting or closing (`:word[greeting]{id="14fa7cb0-6eef-5432-8492-af75ad4f727b"}`), and compliant acceptance (`:word[compliant]{id="97ef4b7d-7f55-5271-8931-d857bf09c9ba"}`).'),
  ('e813898f-2977-5195-b505-082ea2fd9f62', 'reference', 'reference', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 8, 'pronouns, demonstratives, discourse pointers', 'cv nominal stems that track participants, anchor deixis, form questions, and link flat paratactic clauses without subclause nesting. because they function as nominal stems, they take `c1.01` case suffixes directly.

the ten reference words cover four functions:

- personal pronouns: clusivity-marking first person exclusive (`:word[1p exclusive]{id="50ca0dff-c69b-5231-9d31-81ae42ec97bb"}`) and inclusive (`:word[1p inclusive]{id="67c930c6-6865-503c-8508-a444b2d505d6"}`), second person (`:word[2p pronoun]{id="c3f8e865-004a-5cba-9711-a8edf5c360c5"}`), and proximate (`:word[3p proximate]{id="86ea196a-f489-5250-bb0c-321d7a154763"}`) vs. obviate (`:word[3p obviate]{id="acfc270d-e572-56bc-9ce5-237e7852450c"}`) third-person tracking.
- variable and generic pronouns: interrogative (`:word[interrogative pronoun]{id="10a6bf38-7e44-5c9e-a514-30aa47d349d3"}`) and indefinite (`:word[indefinite pronoun]{id="9000fba9-c0a0-5e3a-98eb-9537744be05d"}`).
- deixis: a compositional demonstrative base (`:word[demonstrative]{id="e37421ef-9acc-5daf-8829-4859f5baf457"}`) that combines with lexical roots for proximal, distal, person-anchored, or multi-dimensional pointing.
- discourse pointers: anaphoric (`:word[anaphoric pointer]{id="5098cc14-0330-5210-a7c7-d78baee9f83e"}`) and cataphoric (`:word[cataphoric pointer]{id="d96f8756-2d11-5379-b518-df0eb58553d9"}`), which point to adjacent clauses and take `c1.01` cases to express complex inter-clausal relations.'),
  ('ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'quantity', 'quantity', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 9, 'numerals (base-6) and grammatical quantifiers', 'cv numerals, quantifiers, and set-focus postfixes used for exact counting, mathematical expression, and scoping over sets. bare nouns carry general, number-neutral reference; `c1.08` markers attach only when count or set scope is needed.

the twelve elements cover three related systems:

- base-6 (senary) numerals: digits zero through five (`:word[zero]{id="dc64a80f-c912-5f60-91ae-d0ec545f0f81"}`, `:word[one]{id="c65d0663-7815-5103-81ce-cc7838eb5b3f"}`, `:word[two]{id="4f0b6790-adce-5fba-8d72-7f2f1f3ea435"}`, `:word[three]{id="c3286201-281e-5f61-bbb3-33fbed1e9098"}`, `:word[four]{id="3117f55c-ea7d-512e-b9b8-a07a70c13186"}`, `:word[five]{id="f1131332-268d-55d9-aa34-571d4d00542f"}`) and the positional base-6 multiplier operator (`:word[base six]{id="8b46df9a-8499-5801-ad90-e6d56b6326e1"}`, representing `*6^`).
- set quantifiers: existential (`:word[existential quantifier]{id="558038c4-3e43-5378-9d34-357287c87405"}`), universal (`:word[universal quantifier]{id="97117179-2ee3-53f0-9f8c-992024bb7194"}`), and distributive (`:word[distributive quantifier]{id="c100410b-e597-54b1-965f-e263f173a5f6"}`).
- scalar and set focus: exclusive focus (`:word[exclusive quantifier]{id="92d2e581-945e-5889-bbbe-410453c680b2"}`, restricting to a sole referent) and additive focus (`g08.12`, adding a referent to an existing set or expectation).'),
  ('ce2a8869-bbf8-5fb9-a4ba-b0e67d420e52', 'connector', 'connector', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 10, 'word-building linkers (2-place: X-op-Y)', 'binary cv infixes (`x-op-y`) placed between two stems to define how the right-hand stem (`y`) modifies, coordinates with, blends into, or possesses the left-hand head (`x`).

the eleven connectors divide into two groups:

- general compounding and coordination: the compound head-modifier divider (`:word[compound divider]{id="e31da195-0674-513f-853b-453490145055"}`), symmetric coordination (`:word[and]{id="3e632490-4bbe-5d33-b223-b90dda1ed84a"}`), symmetric concept blending (`:word[concept blend]{id="aff282ec-b160-5089-9258-198ebc01cb74"}`), and the tail-specified general connector (`:word[grammar mark]{id="d9968079-ce20-59f6-ac6d-ca8961890792"}`), whose exact relation is defined by a single lexical root immediately following it (such as boolean logical connectives).
- possessive infixes: alienable ownership (`:word[alienable possession]{id="3996fb67-1d9c-53e7-a9c6-679eaa2db17a"}`), inalienable body-part, kinship, or inherent relation (`:word[inalienable possession]{id="3e435053-e9dd-5360-b6b2-4d4b5a0b4694"}`), transient holding or use (`:word[transient possession]{id="1228397e-db56-5b4f-9b2d-9ab95065a388"}`), social or contextual association (`:word[associative possession]{id="607fda78-f52a-5e90-af3c-6943fe98bfd4"}`), abstract trait or state (`:word[abstract possession]{id="0510a69a-4fae-5974-a742-9dd0e252ce2e"}`), productive authorship (`:word[authorship possession]{id="41b000ba-65a0-5f23-868e-481672ed1c2c"}`), and depictive or topic possession (`:word[depictive possession]{id="97989628-b2a4-5917-8e3f-618d7125d718"}`).'),
  ('e17d124d-c337-565b-8ffc-62c053f68165', 'possessive', 'possessive', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 11, 'possessive infixes (2-place: X-op-Y)', ''),
  ('d53ebcb9-45b3-5e05-b303-570c1837ab4f', 'degree', 'degree', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 12, 'scale, grading, and polarity postfixes (1-place: X-op)', 'unary cv postfixes (`x-op`) attached inside stems to grade scalar dimensions or apply polarity and negation.

the nine elements form two symmetric subsystems:

- scalar grading: high (`:word[high degree]{id="e7cec3fc-79ab-5186-adec-d16f502bdd40"}`), moderate (`:word[moderate degree]{id="0ec3c826-f319-59eb-9e85-a773f8ca53bd"}`), low (`:word[low degree]{id="a8b00a75-f1cd-5e4e-8364-17a318e8c2ab"}`), zero or privative absence (`:word[absence]{id="3311f7b9-6b04-5ac3-b4be-76cc2bc33fc4"}`), excessive threshold (`:word[excessive degree]{id="43f54ca0-292b-55a4-ad3d-972290a77fc7"}`), and insufficient threshold (`:word[insufficient degree]{id="d653a852-6fb8-5785-b411-6fc71f618cec"}`). this lets neutral dimension roots express poles symmetrically without lexical markedness, and powers comparative clauses when paired with `:word[comparative]{key="ak"}` (`c1.02`).
- polarity and negation: polar reversal or opposite (`:word[opposite]{id="d31e84cd-7f1c-5955-9814-c621e423d9e2"}`), neutral logical negation (`:word[negation]{id="dbe48495-fe88-5daa-a902-b83812006e37"}`), and alterity or other-than negation (`:word[other than]{id="a8d28f19-34a1-5a0f-9a15-ca71246dbe74"}`).'),
  ('c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'derivation', 'derivation', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 13, 'phase, configuration, participant, and framing postfixes (1-place: X-op)', 'unary cv postfixes (`x-op`) attached inside stems to shift an entity''s phase, configuration, participant focus, or metalinguistic framing.

the ten elements cover four derivational operations:

- phase and outcome: completive goal-reached outcome (`:word[completive]{id="c8c33254-277b-5de0-8f1b-635d69473e70"}`), inceptive beginning or nascent stage (`:word[inceptive]{id="4902539a-61c7-5895-a3ea-0c25aaa3f5b3"}`), and terminative ending or residual stage (`:word[terminative]{id="1cf9a340-9378-5af0-9242-b7b5ca24f9c0"}`).
- configuration: proximal portion or slice of a whole (`:word[portion]{id="c0c31010-d64e-5611-8566-f6e2bcfaef9a"}`) and coalescent collective or unified group (`:word[coalescent]{id="1f77c762-9602-5f46-af19-ad658ab1baea"}`).
- participant conversion: converting a process stem to refer to its patient or target (`:word[process target]{id="e58fbe61-4a83-5138-ba99-4da7fee40042"}`) or its domain-neutral agent or doer (`:word[process agent]{id="f0ae6d78-857f-5fba-98f9-a36884ec80ee"}`).
- framing and essence: proper name or loanword marker (`:word[name marker]{id="6bb07cdf-4752-5ebb-bc8d-19560088e529"}`), representative essence for fictional, imagined, or depicted entities (`:word[representative]{id="8a155e1f-6171-55dd-a81f-c8c989782992"}`), and explicit within-domain figurative metaphor (`:word[metaphor]{id="c2c81e5d-3343-50e8-a8ed-7f9cb16b10f1"}`).'),
  ('7471aee6-bc79-5688-8d14-06487e7b0092', 'domain', 'domain', 'function'::public.enum_category_type, 'CV'::public.enum_syllable_shape, 14, 'the 8 ontological domain-shifting postfixes (1-place: X-op)', 'the eight unary cv postfixes (`x-op`) that shift a lexical stem out of its default home domain and into one of the eight ontological domains (`c2.01–c2.08`).

each suffix maps one-to-one onto a lexical domain: natural-world (`:word[natural-world domain]{id="fcb212b3-0e1e-5db0-925c-b365d9d967bd"}` -> `c2.01`), biology (`:word[biology domain]{id="f8cb7f41-110d-50a3-9a03-693235323509"}` -> `c2.02`), motion (`:word[motion domain]{id="1fb9cead-5de8-5e6c-89b6-4b7a122adf49"}` -> `c2.03`), artifact (`:word[artifact domain]{id="57d2e8d5-c329-5c52-b24a-85f68f414a2b"}` -> `c2.04`), sense (`:word[sense domain]{id="f1ddadfb-3b51-593e-bc23-ffcfd2da8364"}` -> `c2.05`), mind (`:word[mind domain]{id="e7e8bf15-4b45-57dc-ab58-d89507b336c5"}` -> `c2.06`), society (`:word[society domain]{id="827905f9-c25c-53a8-9b56-d9cb41dc9103"}` -> `c2.07`), and form (`:word[form domain]{id="f7d8e5ef-3957-5941-98a0-398d961132d7"}` -> `c2.08`). attaching a domain postfix projects a root''s core image-schema into a new conceptual realm, acting as a systematic metaphor and derivation engine. domain postfixes are omitted when a root is used in its default domain.'),
  ('90af59ae-84af-5f20-b074-b57f41dc949d', 'natural-world', 'natural-world', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 1, 'physical world, materials, elements, weather', 'lexical roots for the non-living physical world, raw materials, substances, chemical elements, states of matter, geological terrain, celestial bodies, and weather phenomena (for example: stone, water, fire, air, metal, clay, rain, wind, star). targeted by the matter domain postfix `:word[natural-world domain]{id="fcb212b3-0e1e-5db0-925c-b365d9d967bd"}` (`g12.01`).'),
  ('a1a00f2e-314e-56eb-8665-aa56c79011b8', 'biology', 'biology', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 2, 'living organisms, anatomy, bodily functions', 'lexical roots for living organisms, flora, fauna, fungi, anatomy, organic tissues, life stages, health, and involuntary or homeostatic bodily functions (for example: plant, animal, seed, skin, bone, heart, eat, sleep, grow, death). targeted by the biology domain postfix `:word[biology domain]{id="f8cb7f41-110d-50a3-9a03-693235323509"}` (`g12.02`).'),
  ('9210c2a7-a398-593b-bbbf-deab8db6ac40', 'motion', 'motion', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 3, 'motion, mechanics, physical forces, actions', 'lexical roots for kinetic actions, locomotion, posture, mechanical forces, physical interactions, transformations, and the transfer of objects through space (for example: move, arrive, stay, push, cut, break, hold, give, take, open, finish). targeted by the motion domain postfix `:word[motion domain]{id="1fb9cead-5de8-5e6c-89b6-4b7a122adf49"}` (`g12.03`).'),
  ('8e58c975-704a-59c8-a0df-85ccac3eaefb', 'artifact', 'artifact', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 4, 'artifacts, tools, technology, built spaces', 'lexical roots for human-made objects, tools, vessels, clothing, shelter, built environments, prepared foods, media, currency, and technology (for example: tool, container, house, table, cloth, page, cord, bread, medicine, money). targeted by the artifact domain postfix `:word[artifact domain]{id="57d2e8d5-c329-5c52-b24a-85f68f414a2b"}` (`g12.04`).'),
  ('e28244f1-d460-56bd-8da0-ab08fed59bf2', 'sense', 'sense', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 5, 'perception, sensory qualities, textures, evaluation', 'lexical roots for sensory perception, physical qualities, colors, luminance, sound, taste, smell, tactile textures, thermal states, and aesthetic or functional evaluations (for example: see, hear, sound, color, cold, sweet, clean, strong, good, bad). targeted by the sense domain postfix `:word[sense domain]{id="f1ddadfb-3b51-593e-bc23-ffcfd2da8364"}` (`g12.05`).'),
  ('757367af-5743-5580-964c-2e1de75def6b', 'mind', 'mind', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 6, 'cognition, emotion, volition, internal states', 'lexical roots for cognition, emotion, mood, volition, memory, attention, imagination, beliefs, and internal psychological states (for example: feel, know, control, love, fear, play, sacred, think, decide, dream). targeted by the mind domain postfix `:word[mind domain]{id="e7e8bf15-4b45-57dc-ab58-d89507b336c5"}` (`g12.06`).'),
  ('4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'society', 'society', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 7, 'society, kinship, culture, communication, art', 'lexical roots for people, social roles, kinship, community, culture, communication, language, writing, art, custom, cooperation, conflict, and exchange (for example: person, parent, group, speak, name, symbol, custom, trade). targeted by the society domain postfix `:word[society domain]{id="827905f9-c25c-53a8-9b56-d9cb41dc9103"}` (`g12.07`).'),
  ('285bfdac-d159-579a-a044-df4c2583277f', 'abstract-forms-relations', 'abstract-forms-relations', 'content'::public.enum_category_type, 'CVN'::public.enum_syllable_shape, 8, 'space, geometry, time, quantity, abstract relations', 'lexical roots for space, geometry, dimensions, relative position, boundaries, time, cycles, quantity, order, systems, patterns, and abstract relations (for example: size, time, center, front, back, edge, top, bottom, round, block, same, different, number). targeted by the form domain postfix `:word[form domain]{id="f7d8e5ef-3957-5941-98a0-398d961132d7"}` (`g12.08`).');

insert into public.words (id, category_id, spelling, definition, expanded_md, origins, derivation, sort_order) values
  ('e25a4cb8-2be1-5255-b5ec-577a4fa81228', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'es', array['nominative case', 'volitional agent', 'actor', 'comparee']::text[], 'volitional agent, actor, or comparee. marks the deliberate initiator of an action or the subject being evaluated in a comparison.

- **agent**: activated with transitive (`:word[transitive]{id="6adf6378-e3a0-5205-b6c0-b9c068de4e7f"}`) verbs. marks the volitional doer acting upon an accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) object.
- **actor**: activated with intransitive process (`:word[intransitive process]{id="1e02cd4e-038b-5ff4-b63d-29a6e32888ec"}`) verbs. marks a volitional performer of a self-contained action (e.g. walking, running). contrasts with accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) for non-volitional processes and experiencer (`:word[experiencer case]{id="21fde7d2-0cba-5d69-8158-145255ec887b"}`) for involuntary sensations.
- **comparee**: activated with comparative (`:word[comparative]{key="ak"}`) verbs. marks the entity being measured against the accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) standard.', '', NULL, 1),
  ('d8abb6b9-de37-5da9-b0e0-1ab46663df9a', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'om', array['accusative case', 'patient', 'theme', 'transferred or perceived object', 'non-volitional stative/process subject', 'standard of comparison (''than'')']::text[], 'patient, theme, non-volitional intransitive subject, or standard of comparison. serves as the primary undergoer macro-role, with the verb determining the exact sub-meaning.

- **patient**: activated with transitive (`:word[transitive]{id="6adf6378-e3a0-5205-b6c0-b9c068de4e7f"}`) action or change verbs. marks an entity physically impacted, altered, created, or destroyed.
- **theme.transferred**: activated with transfer, exchange, or communication verbs (e.g. give, send, buy, sell, trade). marks the item moved, conveyed, or targeted in the exchange, while the receiver takes recipient (`:word[recipient case]{id="385c3f78-c09a-587b-9c5e-393314e9abd4"}`).
- **theme.stimulus**: activated with sensory, emotional, or cognitive verbs paired with an experiencer (`:word[experiencer case]{id="21fde7d2-0cba-5d69-8158-145255ec887b"}`). marks the object perceived, felt toward, or thought of.
- **subject.stative**: activated with intransitive state (`:word[intransitive state]{id="949b658f-1601-538a-b807-f2ee7a25d4a9"}`) verbs. marks the entity holding a quality, identity, or static condition.
- **subject.process**: activated with intransitive process (`:word[intransitive process]{id="1e02cd4e-038b-5ff4-b63d-29a6e32888ec"}`) verbs when the subject lacks volition. marks an entity passively undergoing a process or motion (e.g. a river flowing, ice melting, a person falling).
- **standard**: activated with comparative (`:word[comparative]{key="ak"}`) verbs. marks the benchmark (''than'' object) against which the nominative (`:word[nominative case]{id="e25a4cb8-2be1-5255-b5ec-577a4fa81228"}`) comparee is measured.
- **clause.object**: activated when attached to a discourse pointer (`this-after` or `that-before`) with a speech, perception, or cognition verb. embeds the referenced clause as the direct object.', '', NULL, 2),
  ('21fde7d2-0cba-5d69-8158-145255ec887b', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'et', array['experiencer case', 'conscious perceiver', 'feeler', 'mental', 'emotional', 'or sensory state holder']::text[], 'conscious perceiver, feeler, or mental and sensory state holder.

- **perception**: activated with sensory verbs (e.g. see, hear, smell, feel) with an accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) stimulus. marks involuntary or receptive perception, contrasting with nominative (`:word[nominative case]{id="e25a4cb8-2be1-5255-b5ec-577a4fa81228"}`) for deliberate observation (e.g. looking at, listening to).
- **emotion**: activated with emotional or cognitive verbs (e.g. fear, love, enjoy, remember). marks the conscious feeler or thinker.
- **sensation**: activated with intransitive state (`:word[intransitive state]{id="949b658f-1601-538a-b807-f2ee7a25d4a9"}`) or process (`:word[intransitive process]{id="1e02cd4e-038b-5ff4-b63d-29a6e32888ec"}`) verbs describing internal bodily or mental conditions (e.g. cold, tired, hungry). contrasts with accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) to distinguish felt experience (''i am cold'') from objective physical state (''the water is cold'').', '', NULL, 3),
  ('385c3f78-c09a-587b-9c5e-393314e9abd4', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'os', array['recipient case', 'dative', 'receiver of transfer or communication']::text[], 'dative receiver of transfer or communication.

- **transfer**: activated with physical transfer or transaction verbs (e.g. give, hand, send, sell). marks the animate or institutional party receiving the accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) theme.
- **communication**: activated with speech, signaling, or demonstration verbs (e.g. tell, ask, show). marks the addressee receiving the message or information.

contrasts with allative (`:word[allative case]{id="dc223dd5-2e74-55be-b59f-a7de7a1b1f87"}`), which marks spatial endpoints or inanimate destinations rather than a receiving party.', '', NULL, 4),
  ('bf8b909b-6216-5097-bf8b-ba4df8eee5de', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'on', array['beneficiary case', 'for the benefit of', 'beneficiary']::text[], 'marks a participant who benefits from the clause.

- **benefit**: activated with any action or state verb. marks the entity for whose advantage, well-being, or sake the event occurs (''for the benefit of'').
- **proxy**: activated with volitional action verbs when an agent acts on someone else''s behalf. contrasts with substitutive (`:word[substitutive case]{id="7404e554-1427-5105-8610-83f544a88426"}`), which emphasizes replacing someone rather than helping them.', '', NULL, 5),
  ('a566ed99-f049-5673-9275-8022e5d6d42f', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ok', array['topic case', 'about', 'regarding', 'concerning', 'subject matter of discourse', 'thought', 'or media']::text[], 'aboutness or subject matter (''about, regarding, concerning'').

- **discourse**: activated with communication, media, or documentation verbs and nouns (e.g. talk, read, write, story). marks the subject matter being discussed or depicted.
- **cognition**: activated with mental verbs (e.g. think, wonder, worry, dream). marks the subject occupying the mind, especially when an accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) object is already present or no direct object is taken.

never used for physical containment (use locative `:word[locative case]{id="9b70fb83-02e9-52b7-af62-981e060dc544"}` or a compound) or transferred objects (use accusative `:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`).', '', NULL, 6),
  ('9b70fb83-02e9-52b7-af62-981e060dc544', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'in', array['locative case', 'at', 'in', 'on', 'during', 'static location in space or time']::text[], 'static location in space or time (''at, in, on, during'').

- **spatial**: activated with place, surface, or container nouns. marks static physical position without motion toward or away.
- **temporal**: activated with time nouns (e.g. day, night, noon, winter). marks the point or window in time when the event occurs.
- **discourse.concurrent**: activated when attached to a discourse pointer (`that-before`). links two clauses as simultaneous (''meanwhile, at that same time'').', '', NULL, 7),
  ('352693c2-013f-5a0f-a91f-064199682539', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ac', array['ablative case', 'from', 'origin', 'source', 'since', 'starting point in space', 'time', 'or state']::text[], 'starting point in space, time, or state (''from, origin, source, since'').

- **spatial.origin**: activated with motion or transfer verbs with place nouns. marks the point of departure or physical source.
- **temporal.start**: activated with time nouns. marks the starting boundary in time (''since, starting from'').
- **state.origin**: activated with change or transformation verbs. marks the initial state or material from which something transforms.
- **discourse.sequence**: activated when attached to a discourse pointer (`that-before`). links two clauses sequentially (''after that, and then, since then'').', '', NULL, 8),
  ('dc223dd5-2e74-55be-b59f-a7de7a1b1f87', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'an', array['allative case', 'to', 'toward', 'destination', 'until', 'into', 'endpoint in space', 'time', 'state', 'or exchange gain']::text[], 'endpoint in space, time, state, or exchange (''to, toward, destination, until, into'').

- **spatial.destination**: activated with motion or placement verbs with place nouns. marks the physical target or arrival point.
- **spatial.direction**: activated with orientation or aimed verbs (e.g. face, shout, swing). marks direction without implying physical arrival or impact.
- **temporal.end**: activated with time nouns. marks the ending boundary in time (''until, up to'').
- **state.result**: activated with change or transformation verbs (e.g. melt, freeze, turn). marks the resulting state or form (''into'').
- **exchange.gain**: activated with outgoing exchange verbs (e.g. sell, give, convert) where the accusative (`:word[accusative case]{id="d8abb6b9-de37-5da9-b0e0-1ab46663df9a"}`) is the item parted with. marks the money, item, or value gained in return (''sold for five coins'').
- **discourse.endpoint**: activated when attached to a discourse pointer (`that-before`). means ''until then, up to that point''.', '', NULL, 9),
  ('2ab47e9d-2024-58ee-8e3b-5d6af200d2bc', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ik', array['extent case', 'over', 'for the span of', 'spatial extent or temporal duration']::text[], 'spatial extent or temporal duration (''over, across, for the span of'').

- **spatial**: activated with distance, length, or area nouns. marks the physical span covered by an action or state (e.g. walking five kilometers).
- **temporal**: activated with duration nouns (e.g. hours, years, a moment). marks how long an action or state continues.

contrasts with locative (`:word[locative case]{id="9b70fb83-02e9-52b7-af62-981e060dc544"}`), which locates an event at a point or frame rather than measuring its span.', '', NULL, 10),
  ('f5f0915f-02b4-5c1c-a0c4-2f69cd159b80', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ut', array['perlative case', 'along', 'through', 'via', 'path or route traversed']::text[], 'path, route, or conduit traversed (''along, through, via'').

- **spatial.path**: activated with motion verbs with path, opening, or medium nouns (e.g. road, forest, tunnel, air). marks the route or medium moved through.
- **channel**: activated with communication or transfer verbs with conduit nouns (e.g. mail, radio, messenger). marks the channel through which something is sent.', '', NULL, 11),
  ('fb3c837d-e263-5faf-8019-164645838de1', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'us', array['manner case', '-ly', 'in the way of', 'how an action is performed', 'like', 'resembling (similative)']::text[], 'how an action is performed, including similative resemblance (''-ly, in the way of, like, resembling'').

- **quality**: activated with quality, state, or abstract action nouns. modifies how the verb is carried out (e.g. quickly, gently, carefully).
- **similative**: activated with concrete entity, creature, or role nouns (e.g. deer, child, doctor). expresses analogy or likeness (''like a deer, in the manner of a doctor'').

contrasts with essive (`:word[essive case]{id="7d9a1298-5cb4-5b30-a7c3-6d2b6d7b98a5"}`), which marks actual held status rather than mere resemblance.', '', NULL, 12),
  ('f849d7a9-f3fb-566b-aa1b-18f549e839e5', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ur', array['instrumental case', 'using', 'by means of', 'with', 'reusable tool or instrument']::text[], 'reusable instrument, tool, or means (''using, by means of, with'').

- **tool**: activated with action verbs with concrete object nouns. marks a physical implement or device that is used without being consumed by the action.
- **means**: activated with action verbs with abstract method, skill, or language nouns. marks a non-depletable technique or medium.

contrasts with consumptive (`:word[consumptive case]{id="116cea31-d265-5ff6-a627-283fb136a6e6"}`), which marks depletable fuel, ingredients, or resources used up during the action.', '', NULL, 13),
  ('0704a540-981a-543d-af58-728900b40b55', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'is', array['comitative case', 'accompanying', 'together with', 'companion', 'co-participant']::text[], 'companion or co-participant (''accompanying, together with'').

- **companion**: activated with animate nouns. marks someone participating alongside another argument in the clause.
- **accompaniment**: activated with inanimate nouns. marks an item carried, worn, or present alongside without serving as a tool (e.g. arriving with a bag, tea with milk).', '', NULL, 14),
  ('0f6a134e-7518-5826-9275-bdb156416b94', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'un', array['abessive case', 'without', 'lacking', 'absent', 'except for', 'excluding (exclusory)']::text[], 'absence, lack, or exclusion (''without, lacking, except for, excluding'').

- **absence**: activated with any verb and a missing participant, tool, or feature (''without a map, lacking salt'').
- **exclusory**: activated in clauses containing universal or group quantifiers (e.g. all, everyone, every day). marks the member excluded from the set (''except for sam, excluding sunday'').', '', NULL, 15),
  ('116cea31-d265-5ff6-a627-283fb136a6e6', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'af', array['consumptive case', 'consuming', 'expending', 'on', 'in exchange for', 'depletable resource used up', 'spent', 'or traded away']::text[], 'depletable resource used up, spent, or traded away (''consuming, expending, on, in exchange for''). strictly one-way; always marks what is surrendered or depleted.

- **fuel**: activated with machine, process, or biological verbs. marks power or fuel burned to run the action (''runs on gas, runs on three hours of sleep'').
- **material**: activated with crafting, cooking, or building verbs. marks raw ingredients or single-use supplies consumed into the result (''baked bread using flour, painted using two cans'').
- **expenditure**: activated with effortful verbs with time, energy, or life nouns. marks finite personal or collective resources spent (''wrote it spending two hours, won at the cost of ten lives'').
- **trade.away**: activated with incoming or symmetric exchange verbs (e.g. buy, take, rent, trade). marks the price or item surrendered in exchange (''bought bread for five coins'', ''traded a coat for a hat''). contrasts with allative (`:word[allative case]{id="dc223dd5-2e74-55be-b59f-a7de7a1b1f87"}`), which marks the item gained when selling.
- **sustenance**: activated with survival or feeding verbs. marks what an organism lives on (''survives on leaves'').', '', NULL, 16),
  ('42a29063-dd2a-5ca8-be66-1e70c5d1f7a7', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ot', array['causal case', 'because of', 'caused by', 'therefore', 'realized cause or reason']::text[], 'realized cause or reason (''because of, caused by, therefore''). reason quartet 1/4.

- **cause**: activated with event, force, or state nouns. marks an actual, realized fact that brought about the clause.
- **reciprocity**: activated with social or legal response verbs (e.g. thank, reward, fine, punish). marks the prior deed that prompted the response (''thanked her for her help'').
- **discourse.consequence**: activated when attached to a discourse pointer (`that-before`). links clauses by cause and effect (''because of that, therefore, so'').', '', NULL, 17),
  ('c64aed9d-3431-52b4-9c2f-0f739f3e8620', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ob', array['purposive case', 'for the goal of', 'in order to', 'intended future motive or goal']::text[], 'intended future motive or goal (''for the goal of, in order to''). reason quartet 2/4.

- **goal**: activated with volitional action verbs with target nouns. marks a desired, unrealized outcome motivating the action.
- **discourse.purpose**: activated when attached to a discourse pointer (`that-before` or `this-after`). links clauses by intention (''for that purpose, in order to'').

contrasts with causal (`:word[causal case]{id="42a29063-dd2a-5ca8-be66-1e70c5d1f7a7"}`), which marks a realized cause rather than an unrealized future goal.', '', NULL, 18),
  ('14e65695-8cc1-50e5-a3b3-9bc2122425b7', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'av', array['conditional case', 'given', 'in the event of', 'if', 'hypothetical condition']::text[], 'hypothetical or uncertain condition (''given, in the event of, if''). reason quartet 3/4.

- **condition**: activated with event or state nouns. marks a hypothetical circumstance under which the clause holds (''in case of rain, given enough time'').
- **discourse.condition**: activated when attached to a discourse pointer (`that-before` or `this-after`). links clauses conditionally (''if that is the case, then, on condition that'').', '', NULL, 19),
  ('e1a0f16f-f9f5-5853-a31d-8d762a4d0f79', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ib', array['concessive case', 'despite', 'in spite of', 'although', 'however', 'obstacle overcome']::text[], 'obstacle overcome or contrast (''despite, in spite of, although, however''). reason quartet 4/4.

- **obstacle**: activated with event, force, or state nouns. marks a real or hypothetical barrier that fails to block the clause (''despite the rain, in spite of fear'').
- **discourse.contrast**: activated when attached to a discourse pointer (`that-before`). links clauses by contrast (''however, but, despite that, nevertheless'').', '', NULL, 20),
  ('7d9a1298-5cb4-5b30-a7c3-6d2b6d7b98a5', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'oc', array['essive case', 'as', 'in the capacity of', 'role or status held']::text[], 'role, status, or capacity held during the clause (''as, in the capacity of'').

- **capacity**: activated with profession, role, or function nouns. marks an actual status or office held while performing the action (''works as a doctor, spoke as a leader'').
- **stage**: activated with life-stage or temporary identity nouns. marks the phase or status during which the clause holds (''as a child, while a student'').

contrasts with manner (`:word[manner case]{id="fb3c837d-e263-5faf-8019-164645838de1"}`), which only expresses resemblance rather than actual status.', '', NULL, 21),
  ('32b375f6-ab7f-513b-99a3-7860f73f9f0e', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ov', array['perspective case', 'according to', 'from the viewpoint of', 'as for', 'frame of reference or lens']::text[], 'frame of reference, viewpoint, or lens (''according to, from the viewpoint of, as for'').

- **viewpoint**: activated with animate or experiencer nouns. marks the person whose subjective judgment, standard, or perception frames the clause (''to me, according to sam'').
- **domain**: activated with abstract category or dimension nouns (e.g. cost, law, ethics, weather). narrows the scope or criterion being evaluated (''in terms of cost, as for weather'').', '', NULL, 22),
  ('7404e554-1427-5105-8610-83f544a88426', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'og', array['substitutive case', 'instead of', 'rather than', 'in place of', 'replaced entity or event']::text[], 'replaced entity or event (''instead of, rather than, in place of'').

- **replacement**: activated with any noun parallel to another participant in the clause. marks the entity bypassed or stood in for (''drank tea instead of coffee, went in place of alex'').
- **discourse.alternative**: activated when attached to a discourse pointer (`that-before`). links clauses as alternatives (''instead of that, rather than doing that'').', '', NULL, 23),
  ('dab5a9d8-ea39-5dee-861f-e4b8b4ed3ba9', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'as', array['vocative case', 'direct addressee']::text[], 'direct addressee.

- **address**: activated with animate nouns, names, or titles. directly calls out or identifies the listener. frames the clause from the outside.', '', NULL, 24),
  ('98980b3b-3780-5f18-99f5-2ae5cbbf3900', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'uv', array['affective case', 'speaker''s emotional attitude or feeling toward clause']::text[], 'speaker''s emotional attitude toward the clause.

- **attitude**: activated with emotion or feeling nouns. expresses the speaker''s personal emotional reaction to the entire event (''sadly, thankfully, to my surprise''), independent of any participant''s feelings inside the clause. frames the clause from the outside.', '', NULL, 25),
  ('cef6c3ff-f84c-5791-a616-f7ce11e7d0fb', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'ic', array['assessive case', 'speaker''s evaluation', 'judgment', 'or assessment of clause']::text[], 'speaker''s intellectual evaluation or judgment of the clause.

- **evaluation**: activated with value, truth, or judgment nouns. expresses the speaker''s appraisal of the entire event (''fortunately, strangely, rightly, obviously''). frames the clause from the outside.', '', NULL, 26),
  ('1e02cd4e-038b-5ff4-b63d-29a6e32888ec', 'b163d375-243d-54af-9586-0b496edb799b', 'uc', array['intransitive process', 'marks intransitive process verb (SV)']::text[], '', '', NULL, 1),
  ('949b658f-1601-538a-b807-f2ee7a25d4a9', 'b163d375-243d-54af-9586-0b496edb799b', 'id', array['intransitive state', 'marks intransitive state predicate (SV)']::text[], '', '', NULL, 2),
  ('6adf6378-e3a0-5205-b6c0-b9c068de4e7f', 'b163d375-243d-54af-9586-0b496edb799b', 'at', array['transitive', 'action on object (AVO)', 'marks causative or transitive action on accusative object']::text[], '', '', NULL, 3),
  ('f7c4e2ab-efd5-5555-b90d-639860e42e3d', '26eb3447-0908-5d0e-89bb-494ff5e8925e', NULL, array['comparative', 'compares comparee (-es) to standard (-om)', 'marks comparative predicate (e.g. [size]-la-ak = is bigger than)']::text[], '', '', NULL, 1),
  ('1f7bcd8d-f217-5ce3-b11f-43baeb20c646', 'b163d375-243d-54af-9586-0b496edb799b', 'ul', array['reflexive', 'acts on self', 'subject acts upon itself']::text[], '', '', NULL, 4),
  ('d63d7813-f24b-5198-9c1b-7ef667951e00', 'b163d375-243d-54af-9586-0b496edb799b', 'uk', array['reciprocal', 'acts on each other', 'subjects act mutually upon one another']::text[], '', '', NULL, 5),
  ('ff772b30-b51e-5e7b-8aab-3bd906131af8', '62acc737-65b5-5f27-a264-e912ede991dd', 'fu', array['perfective aspect', 'completed whole', 'action viewed as a bounded or completed unit']::text[], '', '', NULL, 1),
  ('813ae1bd-04ef-5590-83a6-43b14869698f', '62acc737-65b5-5f27-a264-e912ede991dd', 'wu', array['imperfective aspect', 'ongoing', 'open-ended', 'action lacking a defined endpoint']::text[], '', '', NULL, 2),
  ('ccd68f85-2a3e-5294-afac-ddbc0b128c41', '62acc737-65b5-5f27-a264-e912ede991dd', 'ma', array['progressive aspect', 'actively in progress', 'action occurring right at reference time']::text[], '', '', NULL, 3),
  ('6a93beac-a160-52c5-a494-dd81969dd57b', '62acc737-65b5-5f27-a264-e912ede991dd', 'je', array['habitual aspect', 'regular routine', 'custom', 'action occurring regularly or habitually']::text[], '', '', NULL, 4),
  ('04690834-8b03-54ff-85a6-0534bf474d19', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'fe', array['desire modality', 'want to', 'wish', 'hope', 'volitional or optative desire']::text[], '', '', NULL, 1),
  ('abfd70a5-fe5d-5412-9464-9b46ce19ad71', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'di', array['ability modality', 'can', 'able to', 'capability or skill']::text[], '', '', NULL, 2),
  ('27807bc3-a96c-5e8f-830a-a4dd59a49de7', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'wo', array['necessity modality', 'must', 'need to', 'essential requirement']::text[], '', '', NULL, 3),
  ('b7b051fe-de43-504a-a6d6-f3fdc017b42e', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'bo', array['obligation modality', 'ought to', 'supposed to', 'social or moral expectation or duty']::text[], '', '', NULL, 4),
  ('5b10ec34-7e96-5e94-b209-b96cd7ccf484', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'se', array['advisability modality', 'should', 'beneficial to', 'recommended or wise course']::text[], '', '', NULL, 5),
  ('fdafd9cb-7736-5241-b95e-7ca7e0d7cfee', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'da', array['permission modality', 'may', 'allowed to', 'social or deontic permission']::text[], '', '', NULL, 6),
  ('ef9346ab-edeb-5531-936c-52dc3938c99d', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'li', array['prediction modality', 'will', 'expected or predicted occurrence']::text[], '', '', NULL, 7),
  ('9540b220-92bd-56ed-9cd4-841fb08624d3', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'ni', array['possibility modality', 'might', 'may', 'possible', 'epistemic possibility']::text[], '', '', NULL, 8),
  ('91030546-ebbd-57a3-918f-bfd084c96f66', 'c10d4c2a-7736-51bb-a2a8-5bafe3c808d9', 'na', array['hypothetical modality', 'suppose', 'would', 'counterfactual or hypothetical verb frame']::text[], '', '', NULL, 9),
  ('01a140e3-0b35-573f-9265-5902fb7bdc37', '9357bc78-6071-5853-9183-f51c0de9d6e7', 'ta', array['direct evidential', 'witnessed', 'known via clear firsthand sensory observation (present or recent past)']::text[], '', 'ithkuil: observational', NULL, 1),
  ('4456cb3d-08b9-5a9f-a6e1-60295deaa2b8', '9357bc78-6071-5853-9183-f51c0de9d6e7', 'ha', array['memory evidential', 'remembered', 'recalled', 'known from older or less vivid personal memory']::text[], '', 'ithkuil: recollective', NULL, 2),
  ('00646ae3-7091-558c-a29c-e24c48539d55', '9357bc78-6071-5853-9183-f51c0de9d6e7', 'su', array['experiential evidential', 'lived', 'felt internally', 'known through active personal participation or internal bodily/emotional experience']::text[], '', 'tibetan', NULL, 3),
  ('5c18ca44-f9a2-5eed-b57e-d272206537e0', '9357bc78-6071-5853-9183-f51c0de9d6e7', 'ci', array['inferential evidential', 'inferred', 'known by deducing from observable clues', 'evidence', 'or results']::text[], '', 'ithkuil: inferential', NULL, 4),
  ('ae85dc98-0c34-5014-9ca3-be9dd6f30012', '9357bc78-6071-5853-9183-f51c0de9d6e7', 'sa', array['intuitive evidential', 'hunch', 'felt sense', 'known via intuition or tacit pattern recognition']::text[], '', 'ithkuil: intuitive', NULL, 5),
  ('cc22254d-f39d-511f-9ff3-3195077d7c90', '9357bc78-6071-5853-9183-f51c0de9d6e7', 'jo', array['reportative evidential', 'hearsay', 'told', 'known via others'' speech or informal reports']::text[], '', 'ithkuil: reportive', NULL, 6),
  ('35e2e2a0-98ec-5667-8dcd-2863578ad0bb', '9357bc78-6071-5853-9183-f51c0de9d6e7', 'yo', array['authoritative evidential', 'established', 'known from trusted expertise', 'reputable sources', 'or established common knowledge']::text[], '', '', NULL, 7),
  ('2b12bb5a-78db-5138-9244-f04ce0861f83', '17e89a2e-f11b-59e4-8665-105b7a29b969', 'zi', array['imperative mood', 'command', 'request', 'let''s', 'directs listener to act']::text[], '', '', NULL, 1),
  ('b74f6091-162f-50c7-8101-a8ef31919fbd', '17e89a2e-f11b-59e4-8665-105b7a29b969', 'du', array['prohibitive mood', 'negative imperative', 'don''t', 'directs listener not to act']::text[], '', '', NULL, 2),
  ('1d29ff39-6f67-568d-afb5-871b938d2bf2', '17e89a2e-f11b-59e4-8665-105b7a29b969', 'le', array['polar question', 'yes/no question', 'asks for confirmation or tentative request']::text[], '', '', NULL, 3),
  ('81326007-b85c-5d13-85dc-d32d36b6692d', '17e89a2e-f11b-59e4-8665-105b7a29b969', 'zo', array['content question', 'asks for information', 'pairs with interrogative pronoun wa (g07.06)']::text[], '', '', NULL, 4),
  ('08ef4a42-b227-52e3-b5f6-7e10b151b9ae', '17e89a2e-f11b-59e4-8665-105b7a29b969', 'ji', array['affirmative', 'yes', 'agreed', 'true', 'affirmative answer or interactional']::text[], '', '', NULL, 5),
  ('dd7679be-81da-50a3-9b5a-db05351b2a45', '17e89a2e-f11b-59e4-8665-105b7a29b969', 'pu', array['negative', 'no', 'disagreed', 'negative answer or interactional']::text[], '', '', NULL, 6),
  ('14fa7cb0-6eef-5432-8492-af75ad4f727b', '17e89a2e-f11b-59e4-8665-105b7a29b969', 'ki', array['greeting', 'hello', 'goodbye', 'social opening or closing']::text[], '', '', NULL, 7),
  ('97ef4b7d-7f55-5271-8931-d857bf09c9ba', '17e89a2e-f11b-59e4-8665-105b7a29b969', 'to', array['compliant', 'okay', 'will do', 'gladly', 'accepts a request or command']::text[], '', '', NULL, 8),
  ('50ca0dff-c69b-5231-9d31-81ae42ec97bb', 'e813898f-2977-5195-b505-082ea2fd9f62', 'mi', array['1p exclusive', '1st person exclusive pronoun (i', 'me', 'we excl.)', 'speaker(s) excluding addressee']::text[], '', '', NULL, 1),
  ('67c930c6-6865-503c-8508-a444b2d505d6', 'e813898f-2977-5195-b505-082ea2fd9f62', 'ze', array['1p inclusive', '1st person inclusive pronoun (we', 'us incl.)', 'speaker(s) including addressee']::text[], '', '', NULL, 2),
  ('c3f8e865-004a-5cba-9711-a8edf5c360c5', 'e813898f-2977-5195-b505-082ea2fd9f62', 'yu', array['2p pronoun', '2nd person pronoun (you)', 'addressee(s)']::text[], '', '', NULL, 3),
  ('86ea196a-f489-5250-bb0c-321d7a154763', 'e813898f-2977-5195-b505-082ea2fd9f62', 'ke', array['3p proximate', '3rd person proximate pronoun (he', 'she', 'they', 'it)', '3rd person closest to speaker''s point of view or default (in contrast with obviate)']::text[], '', '', NULL, 4),
  ('acfc270d-e572-56bc-9ce5-237e7852450c', 'e813898f-2977-5195-b505-082ea2fd9f62', 'mo', array['3p obviate', '3rd person obviate pronoun', 'secondary or further-removed third-person participant']::text[], '', '', NULL, 5),
  ('10a6bf38-7e44-5c9e-a514-30aa47d349d3', 'e813898f-2977-5195-b505-082ea2fd9f62', 'wa', array['interrogative pronoun', 'what', 'who', 'which', 'question variable']::text[], '', '', NULL, 6),
  ('9000fba9-c0a0-5e3a-98eb-9537744be05d', 'e813898f-2977-5195-b505-082ea2fd9f62', 'va', array['indefinite pronoun', 'one', 'someone', 'people', 'generic person']::text[], '', '', NULL, 7),
  ('e37421ef-9acc-5daf-8829-4859f5baf457', 'e813898f-2977-5195-b505-082ea2fd9f62', 'lo', array['demonstrative', 'this', 'that', 'composes with lexical words for speaker-anchored (proximal/distal)', 'person-anchored', 'or multi-dimensional demonstratives']::text[], '', '', NULL, 8),
  ('5098cc14-0330-5210-a7c7-d78baee9f83e', 'e813898f-2977-5195-b505-082ea2fd9f62', 'ju', array['anaphoric pointer', 'that prior statement or referent', 'points back to preceding sentence or clause']::text[], '', '', NULL, 9),
  ('d96f8756-2d11-5379-b518-df0eb58553d9', 'e813898f-2977-5195-b505-082ea2fd9f62', 'mu', array['cataphoric pointer', 'this next statement or referent', 'points forward to following sentence or clause']::text[], '', '', NULL, 10),
  ('dc64a80f-c912-5f60-91ae-d0ec545f0f81', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'pa', array['zero', 'number 0']::text[], '', '', NULL, 1),
  ('c65d0663-7815-5103-81ce-cc7838eb5b3f', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'we', array['one', 'number 1']::text[], '', '', NULL, 2),
  ('4f0b6790-adce-5fba-8d72-7f2f1f3ea435', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'tu', array['two', 'number 2']::text[], '', '', NULL, 3),
  ('c3286201-281e-5f61-bbb3-33fbed1e9098', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'gi', array['three', 'number 3']::text[], '', '', NULL, 4),
  ('3117f55c-ea7d-512e-b9b8-a07a70c13186', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'so', array['four', 'number 4']::text[], '', '', NULL, 5),
  ('f1131332-268d-55d9-aa34-571d4d00542f', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'lu', array['five', 'number 5']::text[], '', '', NULL, 6),
  ('8b46df9a-8499-5801-ad90-e6d56b6326e1', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'fi', array['base six', 'number operator base *6^']::text[], '', '', NULL, 7),
  ('558038c4-3e43-5378-9d34-357287c87405', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'cu', array['existential quantifier', 'some', 'certain', 'non-specific subset']::text[], '', '', NULL, 8),
  ('97117179-2ee3-53f0-9f8c-992024bb7194', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'ce', array['universal quantifier', 'all', 'every', 'each', 'entirety of set']::text[], '', '', NULL, 9),
  ('c100410b-e597-54b1-965f-e263f173a5f6', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'ru', array['distributive quantifier', 'per', 'apiece', 'for each', 'distributes across items']::text[], '', '', NULL, 10),
  ('92d2e581-945e-5889-bbbe-410453c680b2', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'ca', array['exclusive quantifier', 'only', 'just', 'solely', 'restricts to sole referent']::text[], '', '', NULL, 11),
  ('645957af-ad10-5f37-94fa-ca546f2812a1', 'ea453a36-861c-5c9f-8afa-9e9c2f3f8162', 'za', array['additive focus', 'also', 'too', 'even', 'adds referent to an existing set or scalar expectation (counterpart to g08.11)']::text[], '', '', NULL, 12),
  ('e31da195-0674-513f-853b-453490145055', 'ce2a8869-bbf8-5fb9-a4ba-b0e67d420e52', 'pi', array['compound divider', 'pi divider of general compound', 'links head (left) to modifier group (right)', '2-place infix']::text[], '', '', NULL, 1),
  ('3e632490-4bbe-5d33-b223-b90dda1ed84a', 'ce2a8869-bbf8-5fb9-a4ba-b0e67d420e52', 'ge', array['and', 'general coordinate insertion between two subjects or terms']::text[], '', '', NULL, 2),
  ('aff282ec-b160-5089-9258-198ebc01cb74', 'ce2a8869-bbf8-5fb9-a4ba-b0e67d420e52', 've', array['concept blend', 'merges two semantic clouds symmetrically', '2-place infix']::text[], '', '', NULL, 3),
  ('d9968079-ce20-59f6-ac6d-ca8961890792', 'ce2a8869-bbf8-5fb9-a4ba-b0e67d420e52', 'bi', array['grammar mark', 'marks a grammatical word that has its nature defined by the root word immediately following it', 'used with logical connectives']::text[], '', '', NULL, 4),
  ('3996fb67-1d9c-53e7-a9c6-679eaa2db17a', 'e17d124d-c337-565b-8ffc-62c053f68165', 'ri', array['alienable possession', 'head (left) is owned or acquired by right', '2-place infix']::text[], '', '', NULL, 1),
  ('3e435053-e9dd-5360-b6b2-4d4b5a0b4694', 'e17d124d-c337-565b-8ffc-62c053f68165', 'hu', array['inalienable possession', 'head (left) is body part', 'kin', 'or inherent part of right', '2-place infix']::text[], '', '', NULL, 2),
  ('1228397e-db56-5b4f-9b2d-9ab95065a388', 'e17d124d-c337-565b-8ffc-62c053f68165', 'po', array['transient possession', 'head (left) is currently held or used by right', '2-place infix']::text[], '', '', NULL, 3),
  ('607fda78-f52a-5e90-af3c-6943fe98bfd4', 'e17d124d-c337-565b-8ffc-62c053f68165', 'vi', array['associative possession', 'head (left) is socially or contextually affiliated with right', '2-place infix']::text[], '', '', NULL, 4),
  ('0510a69a-4fae-5974-a742-9dd0e252ce2e', 'e17d124d-c337-565b-8ffc-62c053f68165', 'hi', array['abstract possession', 'head (left) is abstract trait', 'thought', 'or state of right', '2-place infix']::text[], '', '', NULL, 5),
  ('41b000ba-65a0-5f23-868e-481672ed1c2c', 'e17d124d-c337-565b-8ffc-62c053f68165', 'ba', array['authorship possession', 'productive possession', 'head (left) is created or authored by right']::text[], '', '', NULL, 6),
  ('97989628-b2a4-5917-8e3f-618d7125d718', 'e17d124d-c337-565b-8ffc-62c053f68165', 'he', array['depictive possession', 'topic possession', 'head (left) is a depiction of right', 'or right is the topic of left (e.g. [story]-he-[the noble peasant])']::text[], '', '', NULL, 7),
  ('e7cec3fc-79ab-5186-adec-d16f502bdd40', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'la', array['high degree', 'very', 'more', 'augment', 'high pole on scales (or ''more'' with comparative valency g02.04)']::text[], '', '', NULL, 1),
  ('0ec3c826-f319-59eb-9e85-a773f8ca53bd', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'ja', array['moderate degree', 'medium', 'average', 'equal', 'middle point on scales (or ''as/equal'' with comparative valency g02.04)']::text[], '', '', NULL, 2),
  ('a8b00a75-f1cd-5e4e-8364-17a318e8c2ab', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'ti', array['low degree', 'little', 'less', 'diminish', 'low pole on scales (or ''less'' with comparative valency g02.04)']::text[], '', '', NULL, 3),
  ('3311f7b9-6b04-5ac3-b4be-76cc2bc33fc4', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'wi', array['absence', '-less', 'without', 'zero degree', 'privative state (e.g. joyless', 'moistureless)']::text[], '', '', NULL, 4),
  ('43f54ca0-292b-55a4-ad3d-972290a77fc7', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'go', array['excessive degree', 'too much', 'over-', 'beyond desirable or functional threshold']::text[], '', '', NULL, 5),
  ('d653a852-6fb8-5785-b411-6fc71f618cec', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'co', array['insufficient degree', 'too little', 'under-', 'lacking', 'below desirable or functional threshold (counterpart to g10.05)']::text[], '', '', NULL, 6),
  ('d31e84cd-7f1c-5955-9814-c621e423d9e2', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'si', array['opposite', 'inverse', 'un-', 'counter-', 'anti-', 'polar reversal (e.g. unhappy', 'unsatisfactory)']::text[], '', '', NULL, 7),
  ('dbe48495-fe88-5daa-a902-b83812006e37', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'te', array['negation', 'not', 'non-', 'logical negation (e.g. not happy)']::text[], '', '', NULL, 8),
  ('a8d28f19-34a1-5a0f-9a15-ca71246dbe74', 'd53ebcb9-45b3-5e05-b303-570c1837ab4f', 'ho', array['other than', 'alterity negation', 'non-x (e.g. human -> non-human', 'self -> other)']::text[], '', '', NULL, 9),
  ('c8c33254-277b-5de0-8f1b-635d69473e70', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'do', array['completive', 'completive version', 'goal-reached outcome (e.g. search -> find)']::text[], '', '', NULL, 1),
  ('4902539a-61c7-5895-a3ea-0c25aaa3f5b3', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'vu', array['inceptive', 'inceptive extension', 'beginning or nascent stage (e.g. fire -> spark)']::text[], '', '', NULL, 2),
  ('1cf9a340-9378-5af0-9242-b7b5ca24f9c0', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'de', array['terminative', 'terminative extension', 'ending or residual stage (e.g. fire -> embers)']::text[], '', '', NULL, 3),
  ('c0c31010-d64e-5611-8566-f6e2bcfaef9a', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'bu', array['portion', 'proximal extension', 'part or slice of a whole (e.g. loaf of bread -> slice of bread)']::text[], '', '', NULL, 4),
  ('1f77c762-9602-5f46-af19-ad658ab1baea', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'yi', array['coalescent', 'coalescent affiliation', 'unified collective or group (e.g. tree -> forest)']::text[], '', '', NULL, 5),
  ('e58fbe61-4a83-5138-ba99-4da7fee40042', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'vo', array['process target', 'participant conversion to target or patient of process (e.g. love -> beloved)']::text[], '', '', NULL, 6),
  ('f0ae6d78-857f-5fba-98f9-a36884ec80ee', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'be', array['process agent', 'participant conversion to agent or doer of process (e.g. love -> lover)']::text[], '', '', NULL, 7),
  ('6bb07cdf-4752-5ebb-bc8d-19560088e529', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'ya', array['name marker', 'proper name marker', 'marks preceding stem as a proper name or loanword']::text[], '', '', NULL, 8),
  ('8a155e1f-6171-55dd-a81f-c8c989782992', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'ra', array['representative', 'representative essence', 'imagined', 'fictional', 'or depicted entity or event (e.g. died-ra = died onstage or in a game', 'monster-ra = imagined or dream monster)']::text[], '', '', NULL, 9),
  ('c2c81e5d-3343-50e8-a8ed-7f9cb16b10f1', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'ko', array['metaphor', 'explicit figurative or metaphorical usage (e.g. died-ko = exhausted or humiliated', 'monster-ko = horrible person ''you monster'')']::text[], '', '', NULL, 10),
  ('df2215c8-36a7-50e5-955b-af91d5edc62c', 'c3bcb8b2-a2a4-53ad-b7a3-1e2b49bc651f', 'ne', array['clause head', 'marks the main head of the clause. used with linked clauses. the head of the framed clause takes on a role in the main clause.']::text[], '', '', NULL, 11),
  ('fcb212b3-0e1e-5db0-925c-b365d9d967bd', '7471aee6-bc79-5688-8d14-06487e7b0092', 'zu', array['natural-world domain', 'shifts stem to c2.01 (substance', 'natural phenomenon', 'raw material)', '1-place postfix']::text[], '', '', NULL, 1),
  ('f8cb7f41-110d-50a3-9a03-693235323509', '7471aee6-bc79-5688-8d14-06487e7b0092', 'no', array['biology domain', 'shifts stem to c2.02 (living organism', 'body part', 'organic process)', '1-place postfix']::text[], '', '', NULL, 2),
  ('1fb9cead-5de8-5e6c-89b6-4b7a122adf49', '7471aee6-bc79-5688-8d14-06487e7b0092', 're', array['motion domain', 'shifts stem to c2.03 (kinetic action', 'physical force', 'mechanical movement)', '1-place postfix']::text[], '', '', NULL, 3),
  ('57d2e8d5-c329-5c52-b24a-85f68f414a2b', '7471aee6-bc79-5688-8d14-06487e7b0092', 'ro', array['artifact domain', 'shifts stem to c2.04 (human-made tool', 'vessel', 'shelter', 'technology)', '1-place postfix']::text[], '', '', NULL, 4),
  ('f1ddadfb-3b51-593e-bc23-ffcfd2da8364', '7471aee6-bc79-5688-8d14-06487e7b0092', 'ku', array['sense domain', 'shifts stem to c2.05 (sensory quality', 'texture', 'perceptible state)', '1-place postfix']::text[], '', '', NULL, 5),
  ('e7e8bf15-4b45-57dc-ab58-d89507b336c5', '7471aee6-bc79-5688-8d14-06487e7b0092', 'me', array['mind domain', 'shifts stem to c2.06 (cognition', 'emotion', 'volition', 'internal state)', '1-place postfix']::text[], '', '', NULL, 6),
  ('827905f9-c25c-53a8-9b56-d9cb41dc9103', '7471aee6-bc79-5688-8d14-06487e7b0092', 'ga', array['society domain', 'shifts stem to c2.07 (person/role', 'social relationship', 'cultural practice)', '1-place postfix']::text[], '', '', NULL, 7),
  ('f7d8e5ef-3957-5941-98a0-398d961132d7', '7471aee6-bc79-5688-8d14-06487e7b0092', 'pe', array['form domain', 'shifts stem to c2.08 (spatial/temporal relation', 'geometry', 'abstract system)', '1-place postfix']::text[], '', '', NULL, 8),
  ('f931d8b2-29f4-5ed6-af50-e400fd38c2a3', '90af59ae-84af-5f20-b074-b57f41dc949d', 'roc', array['thing', 'phenomenon', 'object', 'matter', 'substance']::text[], '', 'toki pona: ijo', NULL, 1),
  ('a35b1055-b618-5282-a99c-27885cd9ec75', '90af59ae-84af-5f20-b074-b57f41dc949d', 'nom', array['water', 'liquid', 'fluid', 'wet substance', 'beverage']::text[], '', 'toki pona: telo', NULL, 2),
  ('36f11c74-520a-5d6b-a126-5d597af08321', '90af59ae-84af-5f20-b074-b57f41dc949d', 'wur', array['rock', 'stone', 'metal', 'hard mineral', 'solid object']::text[], '', 'toki pona: kiwen', NULL, 3),
  ('dda76ae3-2469-55d7-93c4-13221244fa24', '90af59ae-84af-5f20-b074-b57f41dc949d', 'mon', array['clay', 'dough', 'paste', 'powder', 'semi-solid', 'clinging form']::text[], '', 'toki pona: ko', NULL, 4),
  ('2b193d65-8af1-5dc2-b045-c2ba5fe9d412', '90af59ae-84af-5f20-b074-b57f41dc949d', 'nuv', array['air', 'wind', 'gas', 'atmosphere', 'invisible agent', 'spirit']::text[], '', 'toki pona: kon', NULL, 5),
  ('de15dfc2-81a6-5aca-b302-c220b5c90c95', '90af59ae-84af-5f20-b074-b57f41dc949d', 'yiv', array['fire', 'heat source', 'chemical reaction', 'cooking element']::text[], '', 'toki pona: seli', NULL, 6),
  ('0c74a452-c49b-56ba-ab33-9e6b3402fee3', '90af59ae-84af-5f20-b074-b57f41dc949d', 'sam', array['earth', 'land', 'soil', 'ground', 'world', 'territory', 'outdoors']::text[], '', 'toki pona: ma', NULL, 7),
  ('267afa52-8df6-5768-ba73-c424050cebbb', '90af59ae-84af-5f20-b074-b57f41dc949d', 'yaf', array['sun', 'light', 'brightness', 'glow', 'radiance', 'light source']::text[], '', 'toki pona: suno', NULL, 8),
  ('4ab8bcf6-60e5-54cd-a0b0-7ec325c728b5', '90af59ae-84af-5f20-b074-b57f41dc949d', 'wat', array['bump', 'hill', 'mountain', 'protuberance', 'nose', 'button']::text[], '', 'toki pona: nena', NULL, 9),
  ('2a6c93fc-4ee1-530c-8f0c-20ea228e96db', '90af59ae-84af-5f20-b074-b57f41dc949d', 'ruv', array['hole', 'pit', 'cave', 'doorway', 'window', 'orifice', 'loop']::text[], '', 'toki pona: lupa', NULL, 10),
  ('83c6f205-f380-534c-939e-831cf8781955', '90af59ae-84af-5f20-b074-b57f41dc949d', 'yok', array['grain', 'cereal', 'bread', 'pasta', 'rice', 'staple food']::text[], '', 'toki pona: pan', NULL, 11),
  ('940c1255-63a3-5746-94e0-7d955a584071', '90af59ae-84af-5f20-b074-b57f41dc949d', 'ler', array['medicine', 'cure', 'remedy', 'medical treatment', 'balm']::text[], '', 'toki pona: misikeke', NULL, 12),
  ('cb6b3504-1ece-5cfd-9036-0d678c5de779', '90af59ae-84af-5f20-b074-b57f41dc949d', 'til', array['star']::text[], '', '', NULL, 13),
  ('b93d1a5f-1bea-588b-b81a-0da84308e09f', '90af59ae-84af-5f20-b074-b57f41dc949d', 'rep', array['moon']::text[], '', '', NULL, 14),
  ('afbe13e4-5eb9-55b9-8007-24b90675cab1', '90af59ae-84af-5f20-b074-b57f41dc949d', 'rek', array['lightning spark']::text[], '', '', NULL, 15),
  ('1d938b88-2cbe-5b9a-b1a6-dfe37fb9ef9c', '90af59ae-84af-5f20-b074-b57f41dc949d', NULL, array['sand']::text[], '', '', NULL, 16),
  ('797a2c4b-4523-51a3-a200-b0fb7eeaaa5a', '90af59ae-84af-5f20-b074-b57f41dc949d', NULL, array['mountain']::text[], '', '', NULL, 17),
  ('7ee7263e-ce29-5dd6-aa3f-5a1f0d1d9027', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'zil', array['body', 'physical form', 'torso', 'organism', 'physical state']::text[], '', 'toki pona: sijelo', NULL, 1),
  ('ff49c166-75c6-5a15-aeae-38c9941b6288', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'nev', array['plant', 'vegetation', 'herb', 'grass', 'leaf', 'foliage']::text[], '', 'toki pona: kasi', NULL, 2),
  ('3e699fc0-34d0-5206-8754-c6ba7a22c263', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'not', array['tree']::text[], '', '', NULL, 3),
  ('9addc4e1-965f-5013-adbc-a28d31ba5480', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'dan', array['flower']::text[], '', '', NULL, 4),
  ('e6110a57-adc0-5915-a428-92102cd40fe3', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'vic', array['bush']::text[], '', '', NULL, 5),
  ('43dba676-68b4-5773-8228-7979cf12c85d', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'cut', array['grass']::text[], '', '', NULL, 6),
  ('9043df91-4f18-53fc-ba82-27d15954add1', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'yun', array['fruit', 'vegetable', 'edible plant part', 'berry', 'nut']::text[], '', 'toki pona: kili', NULL, 7),
  ('c7696ea7-6536-516e-be65-8b7e04f16f00', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'mag', array['fungus', 'mushroom', 'mold', 'lichen', 'spore-bearer']::text[], '', 'toki pona: soko', NULL, 8),
  ('d1b89d9f-6ee5-5534-8061-e83fcd37acaa', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'won', array['land animal', 'mammal', 'beast', 'fuzzy creature']::text[], '', 'toki pona: soweli', NULL, 9),
  ('388234d4-532d-57e0-82b3-38b152857bef', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'fen', array['bird', 'flying creature', 'winged animal']::text[], '', 'toki pona: waso', NULL, 10),
  ('87bdcbba-f849-5dd0-94ba-e9b4f0d26f6c', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'wad', array['reptile', 'amphibian', 'scaly or creeping animal']::text[], '', 'toki pona: akesi', NULL, 11),
  ('c3ec2102-5a0b-5d69-b14e-8a01ffd59427', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'yom', array['fish', 'marine animal', 'aquatic creature']::text[], '', 'toki pona: kala', NULL, 12),
  ('d63350ce-58fb-5621-a6d2-7c08dcaa58f8', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'jar', array['bug', 'insect', 'ant', 'spider', 'small arthropod']::text[], '', 'toki pona: pipi', NULL, 13),
  ('0c9a4278-0e25-5e01-8f01-43017110363d', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'sor', array['head', 'skull', 'upper extremity', 'leading part']::text[], '', 'toki pona: lawa', NULL, 14),
  ('7a698f06-b9d2-56cb-889d-4deb39542a87', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'gum', array['mouth', 'lips', 'oral cavity', 'jaw', 'beak']::text[], '', 'toki pona: uta', NULL, 15),
  ('6c39d9b6-8fdf-5f80-a245-67ebb3bbf5d5', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'yal', array['hand', 'arm', 'tactile organ', 'forelimb', 'branch-limb']::text[], '', 'toki pona: luka', NULL, 16),
  ('79097100-a230-5cb4-8f08-a2e095003c7e', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'bam', array['foot', 'leg', 'organ of locomotion', 'lower limb']::text[], '', 'toki pona: noka', NULL, 17),
  ('89ddee8d-2bea-51ba-8ba8-f074966742d9', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'yuv', array['internal organ', 'stomach', 'belly', 'viscera', 'womb']::text[], '', 'toki pona: insa', NULL, 18),
  ('8da4805f-6fc3-59c8-a4fa-974f3a4a85d0', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'von', array['heartbeating', 'heart', 'pulse organ', 'core vitality']::text[], '', 'toki pona: pilin', NULL, 19),
  ('3de3c855-46eb-5b2a-8118-8fc7161576de', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'bel', array['skin', 'bark', 'peel', 'shell', 'hide', 'outer membrane']::text[], '', 'toki pona: selo', NULL, 20),
  ('f006626c-1f73-5e34-bf90-1ed4ba06989e', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'nos', array['eat', 'drink', 'consume', 'swallow', 'ingest', 'nourishment']::text[], '', 'toki pona: moku', NULL, 21),
  ('84085778-67fa-58b6-8d31-b15ca992c010', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'lib', array['sleep', 'rest', 'slumber', 'dormant state']::text[], '', 'toki pona: lape', NULL, 22),
  ('5de31761-9f66-541e-b49b-ad81a2dad530', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'yam', array['sex', 'sexual or intimate bodily union', 'mate']::text[], '', 'toki pona: unpa', NULL, 23),
  ('69d71511-488f-59b8-9794-46ae64837ba0', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'lan', array['dead', 'dying', 'death', 'lifeless', 'fatal']::text[], '', 'toki pona: moli', NULL, 24),
  ('d8590edf-07e8-5304-9b87-d9a0493a3311', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'yul', array['female', 'woman', 'feminine', 'maternal']::text[], '', 'toki pona: meli', NULL, 25),
  ('aed997b9-df2f-5dee-9f4e-e2e8d3267118', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'nuf', array['male', 'man', 'masculine', 'paternal']::text[], '', 'toki pona: mije', NULL, 26),
  ('2b75851f-1a7b-5ba0-9c94-0a2a4771cfee', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'meb', array['non-binary', 'transgender', 'gender-diverse', 'queer']::text[], '', 'toki pona: tonsi', NULL, 27),
  ('377085de-17b2-5b8d-9bec-625e1bc5cce5', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'tiv', array['wing fin']::text[], '', '', NULL, 28),
  ('f87f1459-bd5a-56b0-b565-a0320fbe56f4', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'hul', array['tail rudder']::text[], '', '', NULL, 29),
  ('91e83a9f-c320-5cb7-9202-681fdaab023d', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'tok', array['tooth']::text[], '', '', NULL, 30),
  ('e5fde719-0ce6-5b64-bbdb-e64d398c177f', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'gap', array['claw']::text[], '', '', NULL, 31),
  ('41afe2dc-6b16-51ba-a112-22b3fd7fe2c9', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'jes', array['flesh']::text[], '', '', NULL, 32),
  ('6ae17dd6-c4e1-5b7f-be25-6dc5c9a1916a', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'beg', array['shell']::text[], '', '', NULL, 33),
  ('ee4bde70-afa7-5338-a2ec-0f83e5985084', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'jeg', array['antenna']::text[], '', '', NULL, 34),
  ('01708cb4-aa54-514a-9d99-9f61fa7c485b', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'wud', array['bone']::text[], '', '', NULL, 35),
  ('50d0e1da-2574-5a91-92ad-ad18f20a6131', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'ver', array['heartbeating']::text[], '', '', NULL, 36),
  ('fa842451-13b4-5025-97ad-958270ffe78c', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'for', array['breathing']::text[], '', '', NULL, 37),
  ('adf2158c-f32a-5387-9924-00b4b4dd6144', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'bon', array['digesting metabolize']::text[], '', '', NULL, 38),
  ('d09563a1-7134-57aa-819b-0586b89dd65e', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'ral', array['move', 'motion', 'travel', 'go', 'shift', 'kinetic displacement']::text[], '', 'toki pona: tawa', NULL, 1),
  ('11d2b064-938b-5841-89cf-3d4834a52336', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'lur', array['arrive', 'come', 'become', 'emerge', 'happen', 'summon']::text[], '', 'toki pona: kama', NULL, 2),
  ('19f6ebfa-e2ba-56c5-9145-291226bcd05a', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'mol', array['stay', 'wait', 'endure', 'remain', 'keep', 'protect', 'conserve']::text[], '', 'toki pona: awen', NULL, 3),
  ('e10eeb92-31ca-5d9f-95e4-7e0e5a7782a9', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'yic', array['do', 'act', 'work', 'make', 'build', 'construct', 'labor']::text[], '', 'toki pona: pali', NULL, 4),
  ('85e8cc19-25d9-56ff-86f4-bf716dfc08aa', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'wif', array['give', 'send', 'emit', 'release', 'put', 'provide', 'transfer']::text[], '', 'toki pona: pana', NULL, 5),
  ('974e5e1f-b762-5560-b7c4-35c90c5227ae', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'nob', array['have', 'hold', 'carry', 'contain', 'grasp', 'retain']::text[], '', 'toki pona: jo', NULL, 6),
  ('652f51c7-e350-5ba9-87c9-b605eb65e41b', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'sum', array['take', 'seize', 'grab', 'capture', 'catch', 'appropriate']::text[], '', 'toki pona: lanpan', NULL, 7),
  ('31ac9f98-dc28-50b2-abf2-da896cbb4b90', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'sir', array['hunt', 'forage', 'search for', 'pursue', 'gather']::text[], '', 'toki pona: alasa', NULL, 8),
  ('3d20b1ce-3c90-542b-81d9-fa81ec0f0a0c', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'rab', array['split', 'cut', 'slice', 'divide', 'sever', 'chop', 'piece']::text[], '', 'toki pona: kipisi', NULL, 9),
  ('bc24a8d1-0243-51f1-95c5-071f705837eb', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'mac', array['break', 'damage', 'shatter', 'botch', 'harm', 'disrupt']::text[], '', 'toki pona: pakala', NULL, 10),
  ('b2b8d7ec-b944-560c-a5bf-5bdc056b7132', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'hiv', array['fight', 'battle', 'struggle', 'compete', 'collide', 'challenge']::text[], '', 'toki pona: utala', NULL, 11),
  ('287812e2-e316-58ca-b222-95c3f8ee6e3d', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'zem', array['open', 'begin', 'start', 'turn on', 'initiate', 'unlock']::text[], '', 'toki pona: open', NULL, 12),
  ('1521aca5-099a-5871-8341-459036b9bc12', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'lun', array['finish', 'end', 'close', 'complete', 'stop', 'extinguish']::text[], '', 'toki pona: pini', NULL, 13),
  ('8da7002b-399f-5756-8f9c-8a91698dfbee', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'bub', array['crawl']::text[], '', '', NULL, 14),
  ('bc9734ac-3313-5555-b8b4-9c406a4cb2b5', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'vuf', array['walk']::text[], '', '', NULL, 15),
  ('420947a2-20ba-529b-9f60-1bca84bcc558', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'zas', array['run']::text[], '', '', NULL, 16),
  ('72ccc425-5f84-577d-a4e1-9a57df7fd5bd', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'ris', array['fly swim']::text[], '', '', NULL, 17),
  ('5ec64ec3-2e31-5a78-a985-77f8dac64934', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'mid', array['float']::text[], '', '', NULL, 18),
  ('94b0bd09-3eeb-57a4-84a0-2a45418f01c2', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'kub', array['fall']::text[], '', '', NULL, 19),
  ('57634059-9b79-53ef-9653-843eec495ae2', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'ful', array['flow circulate']::text[], '', '', NULL, 20),
  ('2d1b6e9a-eb18-560f-87ee-975df917722b', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'yof', array['blockage stuck']::text[], '', '', NULL, 21),
  ('6140783a-25e6-532c-a482-fcaadb9709d0', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'min', array['attract']::text[], '', '', NULL, 22),
  ('06edd393-68a3-53c0-8132-19a0294c5697', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'fus', array['repel']::text[], '', '', NULL, 23),
  ('52e82822-1bfa-5074-8731-1417b39d49f9', '9210c2a7-a398-593b-bbbf-deab8db6ac40', NULL, array['push compress']::text[], '', '', NULL, 24),
  ('8a37edf5-5db5-52de-89a7-8e2c4e053a97', '9210c2a7-a398-593b-bbbf-deab8db6ac40', NULL, array['pull stretch']::text[], '', '', NULL, 25),
  ('d8d086a3-d2a9-5ffc-b8b3-1ced7b044b1e', '9210c2a7-a398-593b-bbbf-deab8db6ac40', NULL, array['expand diffuse']::text[], '', '', NULL, 26),
  ('79e58561-da7c-55ca-8399-6525ff135e66', '9210c2a7-a398-593b-bbbf-deab8db6ac40', NULL, array['contract concentrate']::text[], '', '', NULL, 27),
  ('f8df135b-0c4f-59ab-96cd-130e35bd1bea', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'tun', array['tool', 'implement', 'machine', 'device', 'apparatus']::text[], '', 'toki pona: ilo', NULL, 1),
  ('077a2ad3-e866-5373-8d28-50b3c9fcaf2c', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'lad', array['container', 'vessel', 'bag', 'box', 'bowl', 'cup', 'drawer']::text[], '', 'toki pona: poki', NULL, 2),
  ('d76d2756-db77-54d6-a67e-ecc7ab6abc03', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'wom', array['indoor space', 'room', 'house', 'building', 'shelter', 'chamber']::text[], '', 'toki pona: tomo', NULL, 3),
  ('c0b6c7fb-f97b-5400-9e4e-7c9d25852a95', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'lom', array['flat surface', 'horizontal surface', 'table', 'bed', 'floor', 'platform', 'stage']::text[], '', 'toki pona: supa', NULL, 4),
  ('a5d2593d-c851-5e0d-bb6c-df1feb1eff98', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'wir', array['cloth', 'fabric', 'clothing', 'textile', 'curtain', 'privacy layer']::text[], '', 'toki pona: len', NULL, 5),
  ('5e5757a1-8196-55c6-b9ee-a09e445b745a', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'yip', array['flat object', 'flat thin object', 'page', 'book', 'card', 'document', 'screen']::text[], '', 'toki pona: lipu', NULL, 6),
  ('1ae8571d-c3f2-50b4-84f7-edea7c9db018', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'kal', array['cord', 'string', 'rope', 'thread', 'hair', 'wire', 'filament']::text[], '', 'toki pona: linja', NULL, 7),
  ('4897b2f2-3051-54f5-8e7e-81486ca5dc07', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'mud', array['rod', 'stick', 'branch', 'pole', 'shaft', 'long rigid object']::text[], '', 'toki pona: palisa', NULL, 8),
  ('dc062b71-15d0-5cb4-943a-9815f09d5438', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'kek', array['block', 'cube', 'square', 'brick', 'angular polyhedron', 'step']::text[], '', 'toki pona: leko', NULL, 9),
  ('c9fcc920-c64d-5495-a0e2-d6cfb2560854', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'nem', array['ball']::text[], '', '', NULL, 10),
  ('e74a9737-e934-5c4c-ae4b-98107644b23b', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'lin', array['wheel']::text[], '', '', NULL, 11),
  ('9fc67ebf-d48a-521c-9e05-251dea479406', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'lut', array['money', 'currency', 'wealth', 'trade medium', 'resource store']::text[], '', 'toki pona: mani', NULL, 12),
  ('44ac3cfe-18dc-51ea-9a3f-8be5325ca4eb', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'sip', array['arch']::text[], '', '', NULL, 13),
  ('f3321682-f697-53bc-83da-61cfd22d0e6b', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'zet', array['machine']::text[], '', '', NULL, 14),
  ('a8bffcb9-75d3-5712-ace6-04819b80d8de', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'cor', array['ramp incline']::text[], '', '', NULL, 15),
  ('0a510d79-f48d-5d71-81e0-3fd691754ccc', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'zeb', array['step']::text[], '', '', NULL, 16),
  ('50323fd7-a6b9-53c0-a4ca-1b4ae02fb280', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'bet', array['bridge']::text[], '', '', NULL, 17),
  ('3aca6047-8f74-5eeb-a00d-75e6fc31f392', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'vap', array['pillar']::text[], '', '', NULL, 18),
  ('d523903c-5ae2-56b7-beab-8fded9dad313', '8e58c975-704a-59c8-a0df-85ccac3eaefb', 'pab', array['pipe']::text[], '', '', NULL, 19),
  ('f97bf218-8426-5a83-8e5f-231355ee3d53', '8e58c975-704a-59c8-a0df-85ccac3eaefb', NULL, array['metal']::text[], '', '', NULL, 20),
  ('73427993-e099-5eeb-b550-439dbc611325', '8e58c975-704a-59c8-a0df-85ccac3eaefb', NULL, array['faucet source']::text[], '', '', NULL, 21),
  ('8ce4a640-cd3d-562d-aa9b-550f2b00850b', '8e58c975-704a-59c8-a0df-85ccac3eaefb', NULL, array['drain']::text[], '', '', NULL, 22),
  ('adae3383-e034-5dc0-b0ac-0e9955a27583', '8e58c975-704a-59c8-a0df-85ccac3eaefb', NULL, array['basin tub']::text[], '', '', NULL, 23),
  ('3010f08f-8b8c-574d-81f5-0b0585364122', '8e58c975-704a-59c8-a0df-85ccac3eaefb', NULL, array['vehicle ship']::text[], '', '', NULL, 24),
  ('abeb0a23-d97a-5785-91c9-0898738692ea', '8e58c975-704a-59c8-a0df-85ccac3eaefb', NULL, array['ornament gem']::text[], '', '', NULL, 25),
  ('19cbdbc1-c740-504e-811c-c96f5d2542b2', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'ran', array['see', 'look', 'watch', 'observe', 'examine', 'visual perception']::text[], '', 'toki pona: lukin', NULL, 1),
  ('9bcd93a4-d6e7-5f21-9835-df7fb8502fdc', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'wev', array['hear', 'listen', 'auditory perception', 'attend to sound']::text[], '', 'toki pona: kute', NULL, 2),
  ('0c520037-fcb4-5c5f-bc8d-1997463b3ab4', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'lel', array['sound', 'noise', 'voice', 'resonance', 'acoustic vibration']::text[], '', 'toki pona: kalama', NULL, 3),
  ('3ddf3b64-843b-53bc-a55c-fd14187d21eb', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'mul', array['color', 'hue', 'pigment', 'dye', 'chromatic quality']::text[], '', 'toki pona: kule', NULL, 4),
  ('6c71ba03-db43-59e7-8657-b7002d2afc97', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'wil', array['white', 'pale', 'light-colored', 'bleached']::text[], '', 'toki pona: walo', NULL, 5),
  ('d1804c1c-0d96-5139-92e9-9fbadb751e12', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'tom', array['black', 'dark', 'unlit', 'shadow-colored']::text[], '', 'toki pona: pimeja', NULL, 6),
  ('27289de0-d5c8-5ce7-ab27-6203e149d41d', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', NULL, array['grey']::text[], '', '', NULL, 7),
  ('2b861996-7cd8-5c22-af6f-60b1f274f6c6', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', NULL, array['brown']::text[], '', '', NULL, 8),
  ('d31817d0-50f0-553c-82e8-ef8efc14d779', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'nif', array['red', 'crimson', 'warm-hued', 'scarlet']::text[], '', 'toki pona: loje', NULL, 9),
  ('8e97e00e-3548-59d2-bd2d-a5de0e2f2f8a', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'den', array['yellow', 'amber', 'golden', 'sunlit-hued']::text[], '', 'toki pona: jelo', NULL, 10),
  ('5860fbf9-8c82-58d4-89fa-cb7672d16147', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'nel', array['blue', 'cool-hued', 'azure']::text[], '', 'toki pona: laso', NULL, 11),
  ('ccbfb5c8-6f9f-5fe6-b57f-1dba96e10f72', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', NULL, array['green', 'viridian']::text[], '', '', NULL, 12),
  ('08bbaea3-51aa-5483-a23d-e482575e3945', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', NULL, array['magenta', 'violet', 'purple']::text[], '', '', NULL, 13),
  ('9a342891-981a-5eea-88a3-9fc500a667cc', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', NULL, array['cyan']::text[], '', '', NULL, 14),
  ('51433aae-187a-5ea4-b4a3-22a32afd4297', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'zed', array['taste']::text[], '', '', NULL, 15),
  ('ca8d94ac-894e-5968-95b0-483c96de2fe3', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'mev', array['sweet', 'fragrant', 'pleasant-tasting', 'cute', 'gentle']::text[], '', 'toki pona: suwi', NULL, 16),
  ('ea040286-b728-5639-ac12-9454a0d32e05', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', NULL, array['salty']::text[], '', '', NULL, 17),
  ('a08b9706-b692-5faa-a7e7-31d2d21318f8', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'mut', array['spice', 'seasoning', 'ornament', 'extra sensory zest']::text[], '', 'toki pona: namako', NULL, 18),
  ('3c24c448-f154-5d18-92a6-0f6c26c8669f', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'ras', array['disgusting', 'foul', 'toxic', 'rotting', 'unsanitary', 'filthy']::text[], '', 'toki pona: jaki', NULL, 19),
  ('f939c97e-4322-57b5-8fb0-6a24e3d77ba0', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'lig', array['new', 'fresh', 'young', 'novel', 'unspoiled']::text[], '', 'toki pona: sin', NULL, 20),
  ('7a8f3c77-3c74-5cb6-a221-a70bf80cd661', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'yef', array['strange', 'unusual', 'eccentric', 'altered', 'intoxicated']::text[], '', 'toki pona: nasa', NULL, 21),
  ('66f83f36-f494-5c3e-912b-8b9d7f83ac4f', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'lor', array['strong', 'powerful', 'intense', 'energetic', 'forceful']::text[], '', 'toki pona: wawa', NULL, 22),
  ('b5a014d3-a68b-59ca-86eb-0ba04e9eb06d', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'ged', array['feel-touch']::text[], '', '', NULL, 23),
  ('6de33131-34e9-5ec7-bdce-b895675022a6', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'ket', array['warm']::text[], '', '', NULL, 24),
  ('68245a5b-589a-5e76-9180-7b20c095f656', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'tet', array['cold', 'cool', 'frigid', 'chilled', 'raw/uncooked']::text[], '', 'toki pona: lete', NULL, 25),
  ('161757fd-ca9f-5141-82a0-bce83c517ace', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', NULL, array['harmony']::text[], '', '', NULL, 26),
  ('7fb8d38d-1a3e-55db-bac4-e37ec590ede7', '757367af-5743-5580-964c-2e1de75def6b', 'fum', array['feel', 'emotion', 'experience', 'intuition', 'internal state']::text[], '', 'toki pona: pilin', NULL, 1),
  ('cf150cae-19b8-5ae8-9dd6-3cf500f8c13f', '757367af-5743-5580-964c-2e1de75def6b', 'pom', array['know', 'understand', 'skill', 'wisdom', 'cognition', 'memory']::text[], '', 'toki pona: sona', NULL, 2),
  ('693f537a-a8d3-5563-9e89-1fbd6cde41f5', '757367af-5743-5580-964c-2e1de75def6b', 'wor', array['control', 'lead', 'guide', 'plan', 'regulate', 'govern', 'decide']::text[], '', 'toki pona: lawa', NULL, 3),
  ('0c7018d0-b7c9-56a1-8d9c-3c1db531ce7f', '757367af-5743-5580-964c-2e1de75def6b', 'sun', array['love', 'affection', 'compassion', 'care', 'deep respect']::text[], '', 'toki pona: olin', NULL, 4),
  ('58be075c-6521-584e-9058-7ce3d1ac38ba', '757367af-5743-5580-964c-2e1de75def6b', 'zar', array['fear', 'terror', 'horror', 'dread', 'monster', 'alarm']::text[], '', 'toki pona: monsuta', NULL, 5),
  ('414fea24-c31d-5ed8-a91c-2098e2c31ebb', '757367af-5743-5580-964c-2e1de75def6b', 'mim', array['play', 'game', 'art', 'recreation', 'amusement', 'humor']::text[], '', 'toki pona: musi', NULL, 6),
  ('73f0c96f-69e7-56d8-b42d-90ed3494fd58', '757367af-5743-5580-964c-2e1de75def6b', 'miv', array['sacred', 'awe-inspiring', 'transcendent', 'spiritual', 'lofty']::text[], '', 'toki pona: sewi', NULL, 7),
  ('eb28fd53-1b36-58c1-aaae-228ccb2daf77', '757367af-5743-5580-964c-2e1de75def6b', 'yag', array['bad', 'harmful', 'negative', 'defective', 'problematic']::text[], '', 'toki pona: ike', NULL, 8),
  ('71b363c6-d936-527e-b765-46d30b1052b9', '757367af-5743-5580-964c-2e1de75def6b', 'zom', array['good', 'positive', 'harmonious', 'beneficial', 'simple', 'valid']::text[], '', 'toki pona: pona', NULL, 9),
  ('bbfc0cc0-4ba4-5710-8d7c-597d233b9753', '757367af-5743-5580-964c-2e1de75def6b', 'wag', array['awesome', 'epic', 'marvelous', 'extraordinary', 'sublime']::text[], '', 'toki pona: epiku', NULL, 10),
  ('6f773362-7e60-5da2-8e98-e2f514881bd2', '757367af-5743-5580-964c-2e1de75def6b', 'zag', array['think', 'ponder', 'reflect']::text[], '', '', NULL, 11),
  ('eff783b2-3c7b-5688-8341-d137beb4350a', '757367af-5743-5580-964c-2e1de75def6b', NULL, array['memory remember']::text[], '', '', NULL, 12),
  ('9d67d8a7-6b86-53d7-8a03-51139cd477be', '4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'wol', array['person', 'human', 'somebody', 'conscious agent']::text[], '', 'toki pona: jan', NULL, 1),
  ('99824310-f6f5-54a5-ab61-2f20e1a9b3ee', '4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'non', array['parent', 'ancestor', 'creator', 'caretaker', 'sustainer', 'origin']::text[], '', 'toki pona: mama', NULL, 2),
  ('30aafc57-947b-5733-8e5c-e7e0249c5d59', '4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'mat', array['group', 'community', 'society', 'team', 'company', 'tribe']::text[], '', 'toki pona: kulupu', NULL, 3),
  ('e5778491-8ef4-5f08-a884-841add890de3', '4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'zir', array['communicate', 'speak', 'say', 'language', 'discourse']::text[], '', 'toki pona: toki', NULL, 4),
  ('a2385a35-aba5-5109-8e08-eff7768d9166', '4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'bim', array['name', 'word', 'term', 'title', 'lexical identifier']::text[], '', 'toki pona: nimi', NULL, 5),
  ('be4f8d20-ec47-5fc8-9b17-818156f817b7', '4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'wot', array['image', 'picture', 'symbol', 'mark', 'writing', 'representation']::text[], '', 'toki pona: sitelen', NULL, 6),
  ('fd13f2f9-0530-564f-876c-732c7f831117', '4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'fir', array['way', 'path', 'method', 'custom', 'doctrine', 'tradition', 'system']::text[], '', 'toki pona: nasin', NULL, 7),
  ('324d4540-3186-5c86-8461-97c60b14b73f', '4da5a38b-7a34-5604-b59e-818f2ea65d5c', 'ror', array['market', 'trade', 'exchange', 'shop', 'business transaction']::text[], '', 'toki pona: esun', NULL, 8),
  ('1467932e-ed9f-5776-a27d-1cba3ffc8bb0', '285bfdac-d159-579a-a044-df4c2583277f', 'tul', array['size', 'magnitude', 'scale', 'dimension', 'extent', 'bulk']::text[], '', 'toki pona: suli/lili', NULL, 1),
  ('c620f301-c818-587a-94ff-66495d841245', '285bfdac-d159-579a-a044-df4c2583277f', 'wak', array['time', 'duration', 'moment', 'period', 'occasion', 'tempo']::text[], '', 'toki pona: tenpo', NULL, 2),
  ('76b85726-f0bb-522d-bb72-164a9186b3d2', '285bfdac-d159-579a-a044-df4c2583277f', 'rol', array['center', 'inside', 'interior', 'core', 'midst']::text[], '', 'toki pona: insa', NULL, 3),
  ('2b4cd4ac-6427-54ab-aee8-26f3a12559d0', '285bfdac-d159-579a-a044-df4c2583277f', 'ren', array['front', 'face', 'anterior', 'wall', 'foremost surface']::text[], '', 'toki pona: sinpin', NULL, 4),
  ('d7011621-4f4a-5431-a1d6-51152f63e873', '285bfdac-d159-579a-a044-df4c2583277f', 'wod', array['back', 'rear', 'behind', 'posterior']::text[], '', 'toki pona: monsi', NULL, 5),
  ('3667db5d-1810-5d81-995e-3de06a8084f4', '285bfdac-d159-579a-a044-df4c2583277f', 'vum', array['side', 'hip', 'edge', 'vicinity', 'adjacency', 'flank']::text[], '', 'toki pona: poka', NULL, 6),
  ('1f8b8898-36f6-53f3-aeaa-93309e70f281', '285bfdac-d159-579a-a044-df4c2583277f', 'wit', array['top', 'area above', 'summit', 'elevation', 'upper part']::text[], '', 'toki pona: sewi', NULL, 7),
  ('75a7c278-e028-58f8-a1dd-eebb02f8d6cb', '285bfdac-d159-579a-a044-df4c2583277f', 'nag', array['bottom', 'area below', 'base', 'foundation', 'downward']::text[], '', 'toki pona: anpa', NULL, 8),
  ('bff19180-7719-5e59-8195-3c14249826d9', '285bfdac-d159-579a-a044-df4c2583277f', 'hum', array['round', 'circle', 'sphere', 'ball', 'wheel', 'cycle', 'loop']::text[], '', 'toki pona: sike', NULL, 9),
  ('b96396d8-b3b3-579e-803e-6b8bff7c51ff', '285bfdac-d159-579a-a044-df4c2583277f', 'mem', array['same', 'similar', 'equal', 'parallel', 'peer', 'counterpart']::text[], '', 'toki pona: sama', NULL, 10),
  ('8617a6ef-ccb7-56a2-bfec-573b69e83150', '285bfdac-d159-579a-a044-df4c2583277f', 'hil', array['different', 'other', 'altered', 'distinct', 'change', 'variation']::text[], '', 'toki pona: ante', NULL, 11),
  ('bb06e2ce-8618-5516-9a01-0534523778f3', '285bfdac-d159-579a-a044-df4c2583277f', 'tar', array['number', 'count', 'quantity', 'math', 'rank']::text[], '', 'toki pona: nanpa', NULL, 12),
  ('78b95650-bc07-5bfb-baa9-428386966629', '285bfdac-d159-579a-a044-df4c2583277f', 'lub', array['logical and', 'logical and (conjunction: TT). both A and B. 2-place truth gate']::text[], '', '', NULL, 13),
  ('9fd8a145-611f-5fc7-b03c-76004c112200', '285bfdac-d159-579a-a044-df4c2583277f', 'kum', array['logical or', 'logical or (inclusive disjunction: TT', 'TF', 'FT). A', 'B', 'or both. 2-place truth gate']::text[], '', '', NULL, 14),
  ('966f40aa-fd37-5429-81bc-a2d668f11328', '285bfdac-d159-579a-a044-df4c2583277f', 'zek', array['logical xor', 'logical xor (exclusive disjunction: TF', 'FT). either A or B', 'but not both. 2-place truth gate']::text[], '', '', NULL, 15),
  ('67c72c03-fad3-5049-8e76-6961780d76e9', '285bfdac-d159-579a-a044-df4c2583277f', 'cub', array['logical equiv', 'logical equiv (biconditional equivalence: TT', 'FF). both A and B', 'or neither. 2-place truth gate']::text[], '', '', NULL, 16),
  ('7800fc91-aa37-551f-8f7f-1846f3b966e4', '285bfdac-d159-579a-a044-df4c2583277f', 'guc', array['logical nand', 'logical nand (alternative denial: TF', 'FT', 'FF). not both A and B (at most one). 2-place truth gate']::text[], '', '', NULL, 17),
  ('0e091c71-d4f9-5179-ba24-1bfe6fd28518', '285bfdac-d159-579a-a044-df4c2583277f', 'sap', array['logical nor', 'logical nor (joint denial: FF). neither A nor B. 2-place truth gate']::text[], '', '', NULL, 18),
  ('1b80fb26-615e-54a5-95a0-2a2bf0e07735', '285bfdac-d159-579a-a044-df4c2583277f', 'cer', array['logical imp', 'logical imp (material implication: TT', 'FT', 'FF). if A then B (not A without B). 2-place truth gate']::text[], '', '', NULL, 19),
  ('73a77e5d-76b0-582e-9d22-835b7212acc6', '285bfdac-d159-579a-a044-df4c2583277f', 'gur', array['logical proj', 'logical proj (left projection: TT', 'TF). A regardless of whether B (A is true', 'B unconstrained). 2-place truth gate']::text[], '', '', NULL, 20),
  ('1080375f-0568-5945-a6ab-2a7ae4556fe4', '285bfdac-d159-579a-a044-df4c2583277f', 'lag', array['knot']::text[], '', '', NULL, 21),
  ('3b4be95d-c4a8-5357-a9bc-5aa0b9c74cd2', '285bfdac-d159-579a-a044-df4c2583277f', 'wis', array['spiral']::text[], '', '', NULL, 22),
  ('abb5c4ab-8583-57c0-9664-6a78539d95ba', '285bfdac-d159-579a-a044-df4c2583277f', 'zic', array['twist']::text[], '', '', NULL, 23),
  ('cf8f5371-7b0c-55b5-9ce8-0aafe9481c88', '285bfdac-d159-579a-a044-df4c2583277f', 'ber', array['bend']::text[], '', '', NULL, 24),
  ('b38f609c-5b1d-5e7d-b1db-af2ced641e70', '285bfdac-d159-579a-a044-df4c2583277f', 'sen', array['order organized']::text[], '', '', NULL, 25),
  ('ebf20177-f66b-529d-8920-6fcbfb6f4d09', '285bfdac-d159-579a-a044-df4c2583277f', 'cod', array['chaos']::text[], '', '', NULL, 26),
  ('0b7e161f-6088-549d-a4b4-a86c52953d62', '285bfdac-d159-579a-a044-df4c2583277f', 'ced', array['sequence']::text[], '', '', NULL, 27),
  ('9bec3987-1962-5f56-8776-5ffe989c9f48', '285bfdac-d159-579a-a044-df4c2583277f', 'bem', array['level layer']::text[], '', '', NULL, 28),
  ('a6945a7b-ea8d-560c-9da4-5f47fa903979', '285bfdac-d159-579a-a044-df4c2583277f', 'sep', array['boundary']::text[], '', '', NULL, 29),
  ('f5d1a24f-8c7d-5bf3-b2f8-e3da8b1ed82f', '285bfdac-d159-579a-a044-df4c2583277f', 'zel', array['random', 'chance', 'luck', 'probability']::text[], '', '', NULL, 30),
  ('c81adcd8-3287-59f0-a781-95f8003ea8fa', '285bfdac-d159-579a-a044-df4c2583277f', NULL, array['point dot']::text[], '', '', NULL, 31),
  ('a350b031-259e-5b93-9a4b-003a26f7a39f', '285bfdac-d159-579a-a044-df4c2583277f', 'xes', array['agency', 'volitional actor concept']::text[], '', '', NULL, 32),
  ('087526f0-3d9e-582e-b5ea-3ebfdc9d52ec', '285bfdac-d159-579a-a044-df4c2583277f', 'xom', array['patienthood', 'undergoer concept']::text[], '', '', NULL, 33),
  ('b81b4ce7-fb4b-5143-9561-6ad8503e389e', '285bfdac-d159-579a-a044-df4c2583277f', 'lax', array['abundance', 'high degree concept']::text[], '', '', NULL, 34),
  ('cfee5fb5-66ed-5b39-aaa4-7617feb92752', '285bfdac-d159-579a-a044-df4c2583277f', 'tix', array['scarcity', 'low degree concept']::text[], '', '', NULL, 35),
  ('a4960ef3-3849-5540-8b6a-6a275904609e', '285bfdac-d159-579a-a044-df4c2583277f', 'six', array['opposition', 'inverse concept']::text[], '', '', NULL, 36);

insert into public.word_sound_features (word_id, sound_feature_id) values
  ('f931d8b2-29f4-5ed6-af50-e400fd38c2a3', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('a35b1055-b618-5282-a99c-27885cd9ec75', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('a35b1055-b618-5282-a99c-27885cd9ec75', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('36f11c74-520a-5d6b-a126-5d597af08321', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('36f11c74-520a-5d6b-a126-5d597af08321', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('dda76ae3-2469-55d7-93c4-13221244fa24', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('dda76ae3-2469-55d7-93c4-13221244fa24', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('2b193d65-8af1-5dc2-b045-c2ba5fe9d412', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('de15dfc2-81a6-5aca-b302-c220b5c90c95', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('de15dfc2-81a6-5aca-b302-c220b5c90c95', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('0c74a452-c49b-56ba-ab33-9e6b3402fee3', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('0c74a452-c49b-56ba-ab33-9e6b3402fee3', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('267afa52-8df6-5768-ba73-c424050cebbb', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('267afa52-8df6-5768-ba73-c424050cebbb', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('4ab8bcf6-60e5-54cd-a0b0-7ec325c728b5', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('2a6c93fc-4ee1-530c-8f0c-20ea228e96db', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('2a6c93fc-4ee1-530c-8f0c-20ea228e96db', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('83c6f205-f380-534c-939e-831cf8781955', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('940c1255-63a3-5746-94e0-7d955a584071', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('940c1255-63a3-5746-94e0-7d955a584071', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('cb6b3504-1ece-5cfd-9036-0d678c5de779', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('b93d1a5f-1bea-588b-b81a-0da84308e09f', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('b93d1a5f-1bea-588b-b81a-0da84308e09f', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('afbe13e4-5eb9-55b9-8007-24b90675cab1', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('afbe13e4-5eb9-55b9-8007-24b90675cab1', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('7ee7263e-ce29-5dd6-aa3f-5a1f0d1d9027', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('ff49c166-75c6-5a15-aeae-38c9941b6288', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('ff49c166-75c6-5a15-aeae-38c9941b6288', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('3e699fc0-34d0-5206-8754-c6ba7a22c263', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('9addc4e1-965f-5013-adbc-a28d31ba5480', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('43dba676-68b4-5773-8228-7979cf12c85d', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('9043df91-4f18-53fc-ba82-27d15954add1', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('c7696ea7-6536-516e-be65-8b7e04f16f00', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('c7696ea7-6536-516e-be65-8b7e04f16f00', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('d1b89d9f-6ee5-5534-8061-e83fcd37acaa', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('d1b89d9f-6ee5-5534-8061-e83fcd37acaa', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('388234d4-532d-57e0-82b3-38b152857bef', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('388234d4-532d-57e0-82b3-38b152857bef', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('87bdcbba-f849-5dd0-94ba-e9b4f0d26f6c', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('87bdcbba-f849-5dd0-94ba-e9b4f0d26f6c', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('c3ec2102-5a0b-5d69-b14e-8a01ffd59427', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('c3ec2102-5a0b-5d69-b14e-8a01ffd59427', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('d63350ce-58fb-5621-a6d2-7c08dcaa58f8', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('d63350ce-58fb-5621-a6d2-7c08dcaa58f8', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('0c9a4278-0e25-5e01-8f01-43017110363d', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('7a698f06-b9d2-56cb-889d-4deb39542a87', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('6c39d9b6-8fdf-5f80-a245-67ebb3bbf5d5', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('79097100-a230-5cb4-8f08-a2e095003c7e', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('89ddee8d-2bea-51ba-8ba8-f074966742d9', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('8da4805f-6fc3-59c8-a4fa-974f3a4a85d0', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('3de3c855-46eb-5b2a-8118-8fc7161576de', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('3de3c855-46eb-5b2a-8118-8fc7161576de', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('f006626c-1f73-5e34-bf90-1ed4ba06989e', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('84085778-67fa-58b6-8d31-b15ca992c010', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('84085778-67fa-58b6-8d31-b15ca992c010', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('5de31761-9f66-541e-b49b-ad81a2dad530', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('69d71511-488f-59b8-9794-46ae64837ba0', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('69d71511-488f-59b8-9794-46ae64837ba0', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('d8590edf-07e8-5304-9b87-d9a0493a3311', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('aed997b9-df2f-5dee-9f4e-e2e8d3267118', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('2b75851f-1a7b-5ba0-9c94-0a2a4771cfee', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('91e83a9f-c320-5cb7-9202-681fdaab023d', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('e5fde719-0ce6-5b64-bbdb-e64d398c177f', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('41afe2dc-6b16-51ba-a112-22b3fd7fe2c9', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('50d0e1da-2574-5a91-92ad-ad18f20a6131', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('fa842451-13b4-5025-97ad-958270ffe78c', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('fa842451-13b4-5025-97ad-958270ffe78c', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('adf2158c-f32a-5387-9924-00b4b4dd6144', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('d09563a1-7134-57aa-819b-0586b89dd65e', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('11d2b064-938b-5841-89cf-3d4834a52336', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('19f6ebfa-e2ba-56c5-9145-291226bcd05a', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('e10eeb92-31ca-5d9f-95e4-7e0e5a7782a9', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('85e8cc19-25d9-56ff-86f4-bf716dfc08aa', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('974e5e1f-b762-5560-b7c4-35c90c5227ae', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('652f51c7-e350-5ba9-87c9-b605eb65e41b', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('652f51c7-e350-5ba9-87c9-b605eb65e41b', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('31ac9f98-dc28-50b2-abf2-da896cbb4b90', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('31ac9f98-dc28-50b2-abf2-da896cbb4b90', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('3d20b1ce-3c90-542b-81d9-fa81ec0f0a0c', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('3d20b1ce-3c90-542b-81d9-fa81ec0f0a0c', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('bc24a8d1-0243-51f1-95c5-071f705837eb', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('b2b8d7ec-b944-560c-a5bf-5bdc056b7132', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('287812e2-e316-58ca-b222-95c3f8ee6e3d', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('287812e2-e316-58ca-b222-95c3f8ee6e3d', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('1521aca5-099a-5871-8341-459036b9bc12', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('8da7002b-399f-5756-8f9c-8a91698dfbee', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('72ccc425-5f84-577d-a4e1-9a57df7fd5bd', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('5ec64ec3-2e31-5a78-a985-77f8dac64934', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('f8df135b-0c4f-59ab-96cd-130e35bd1bea', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('077a2ad3-e866-5373-8d28-50b3c9fcaf2c', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('d76d2756-db77-54d6-a67e-ecc7ab6abc03', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('a5d2593d-c851-5e0d-bb6c-df1feb1eff98', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('a5d2593d-c851-5e0d-bb6c-df1feb1eff98', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('5e5757a1-8196-55c6-b9ee-a09e445b745a', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('5e5757a1-8196-55c6-b9ee-a09e445b745a', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('1ae8571d-c3f2-50b4-84f7-edea7c9db018', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('1ae8571d-c3f2-50b4-84f7-edea7c9db018', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('4897b2f2-3051-54f5-8e7e-81486ca5dc07', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('dc062b71-15d0-5cb4-943a-9815f09d5438', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('9fc67ebf-d48a-521c-9e05-251dea479406', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('44ac3cfe-18dc-51ea-9a3f-8be5325ca4eb', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('19cbdbc1-c740-504e-811c-c96f5d2542b2', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('9bcd93a4-d6e7-5f21-9835-df7fb8502fdc', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('9bcd93a4-d6e7-5f21-9835-df7fb8502fdc', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('0c520037-fcb4-5c5f-bc8d-1997463b3ab4', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('3ddf3b64-843b-53bc-a55c-fd14187d21eb', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('6c71ba03-db43-59e7-8657-b7002d2afc97', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('6c71ba03-db43-59e7-8657-b7002d2afc97', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('d1804c1c-0d96-5139-92e9-9fbadb751e12', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('d31817d0-50f0-553c-82e8-ef8efc14d779', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('d31817d0-50f0-553c-82e8-ef8efc14d779', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('8e97e00e-3548-59d2-bd2d-a5de0e2f2f8a', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('8e97e00e-3548-59d2-bd2d-a5de0e2f2f8a', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('5860fbf9-8c82-58d4-89fa-cb7672d16147', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('5860fbf9-8c82-58d4-89fa-cb7672d16147', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('ca8d94ac-894e-5968-95b0-483c96de2fe3', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('ca8d94ac-894e-5968-95b0-483c96de2fe3', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('a08b9706-b692-5faa-a7e7-31d2d21318f8', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('a08b9706-b692-5faa-a7e7-31d2d21318f8', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('3c24c448-f154-5d18-92a6-0f6c26c8669f', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('3c24c448-f154-5d18-92a6-0f6c26c8669f', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('f939c97e-4322-57b5-8fb0-6a24e3d77ba0', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('f939c97e-4322-57b5-8fb0-6a24e3d77ba0', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('7a8f3c77-3c74-5cb6-a221-a70bf80cd661', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('66f83f36-f494-5c3e-912b-8b9d7f83ac4f', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('b5a014d3-a68b-59ca-86eb-0ba04e9eb06d', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('68245a5b-589a-5e76-9180-7b20c095f656', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('68245a5b-589a-5e76-9180-7b20c095f656', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('7fb8d38d-1a3e-55db-bac4-e37ec590ede7', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('693f537a-a8d3-5563-9e89-1fbd6cde41f5', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('0c7018d0-b7c9-56a1-8d9c-3c1db531ce7f', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('58be075c-6521-584e-9058-7ce3d1ac38ba', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('58be075c-6521-584e-9058-7ce3d1ac38ba', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('414fea24-c31d-5ed8-a91c-2098e2c31ebb', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('414fea24-c31d-5ed8-a91c-2098e2c31ebb', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('73f0c96f-69e7-56d8-b42d-90ed3494fd58', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('73f0c96f-69e7-56d8-b42d-90ed3494fd58', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('eb28fd53-1b36-58c1-aaae-228ccb2daf77', 'a9916536-1dd4-5369-b5fc-81c516295106'),
  ('71b363c6-d936-527e-b765-46d30b1052b9', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('bbfc0cc0-4ba4-5710-8d7c-597d233b9753', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('9d67d8a7-6b86-53d7-8a03-51139cd477be', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('30aafc57-947b-5733-8e5c-e7e0249c5d59', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('e5778491-8ef4-5f08-a884-841add890de3', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('be4f8d20-ec47-5fc8-9b17-818156f817b7', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('fd13f2f9-0530-564f-876c-732c7f831117', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('324d4540-3186-5c86-8461-97c60b14b73f', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('1467932e-ed9f-5776-a27d-1cba3ffc8bb0', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('c620f301-c818-587a-94ff-66495d841245', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('2b4cd4ac-6427-54ab-aee8-26f3a12559d0', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('d7011621-4f4a-5431-a1d6-51152f63e873', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('3667db5d-1810-5d81-995e-3de06a8084f4', '22a6febe-e219-5943-a202-f833db2d0c26'),
  ('1f8b8898-36f6-53f3-aeaa-93309e70f281', 'f38ed3d8-694a-5137-8766-a6ee38284c41'),
  ('75a7c278-e028-58f8-a1dd-eebb02f8d6cb', '6671b722-f480-5fc3-9bfb-664d5434341b'),
  ('bff19180-7719-5e59-8195-3c14249826d9', '8fa5993d-d556-5f13-b24c-b73766385cb9'),
  ('8617a6ef-ccb7-56a2-bfec-573b69e83150', 'a9916536-1dd4-5369-b5fc-81c516295106');

insert into public.groups (id, category_id, slug, name, description, expanded_md, sort_order) values
  ('bcec33d0-aede-5278-9115-c00af619500c', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'core-arguments', 'core arguments', 'Fluid-S core clause roles.', '', 1),
  ('6f01e0d2-12d4-5daa-89cd-a635cf1a16cf', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'space-and-time', 'space & time', 'Spatiotemporal cases and anchors.', '', 2),
  ('7b09776a-fd09-57b5-b39b-13b51f9d4993', 'c25a84b8-5430-5793-a92d-80ed6d1ca3a4', 'reason-quartet', 'reason quartet', 'Causal, purposive, conditional, and concessive linkers.', '', 3),
  ('1579c23e-77e0-5c54-8be4-ff1ee02b19c6', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'plants', 'plants', 'Flora and edible plant parts.', '', 1),
  ('ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'animals', 'animals', 'Living fauna across habitats.', '', 2),
  ('60f75ec7-e452-5c49-92b3-2234f3d0a446', 'a1a00f2e-314e-56eb-8665-aa56c79011b8', 'body-parts', 'body parts', 'Anatomy and organs.', '', 3),
  ('27bf4b5a-1184-5d7c-b8f5-5338b2084be3', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'locomotion', 'locomotion', 'Ways of moving through space.', '', 1),
  ('9174b61a-9f66-5109-8f9b-1f4ae557479e', '9210c2a7-a398-593b-bbbf-deab8db6ac40', 'forces', 'forces', 'Push, pull, attraction, and expansion.', '', 2),
  ('a405602b-1d7b-5758-b362-ed8942352a2b', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'colors', 'colors', 'Chromatic hues and shades.', '', 1),
  ('50db485c-2413-54b7-b925-f08b068d922f', 'e28244f1-d460-56bd-8da0-ab08fed59bf2', 'perception', 'perception', 'Senses and sensory verbs.', '', 2);

insert into public.word_groups (word_id, group_id) values
  ('e25a4cb8-2be1-5255-b5ec-577a4fa81228', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('d8abb6b9-de37-5da9-b0e0-1ab46663df9a', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('21fde7d2-0cba-5d69-8158-145255ec887b', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('385c3f78-c09a-587b-9c5e-393314e9abd4', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('bf8b909b-6216-5097-bf8b-ba4df8eee5de', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('a566ed99-f049-5673-9275-8022e5d6d42f', 'bcec33d0-aede-5278-9115-c00af619500c'),
  ('9b70fb83-02e9-52b7-af62-981e060dc544', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('352693c2-013f-5a0f-a91f-064199682539', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('dc223dd5-2e74-55be-b59f-a7de7a1b1f87', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('2ab47e9d-2024-58ee-8e3b-5d6af200d2bc', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('f5f0915f-02b4-5c1c-a0c4-2f69cd159b80', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('c620f301-c818-587a-94ff-66495d841245', '6f01e0d2-12d4-5daa-89cd-a635cf1a16cf'),
  ('42a29063-dd2a-5ca8-be66-1e70c5d1f7a7', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('c64aed9d-3431-52b4-9c2f-0f739f3e8620', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('14e65695-8cc1-50e5-a3b3-9bc2122425b7', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('e1a0f16f-f9f5-5853-a31d-8d762a4d0f79', '7b09776a-fd09-57b5-b39b-13b51f9d4993'),
  ('ff49c166-75c6-5a15-aeae-38c9941b6288', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('3e699fc0-34d0-5206-8754-c6ba7a22c263', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('9addc4e1-965f-5013-adbc-a28d31ba5480', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('e6110a57-adc0-5915-a428-92102cd40fe3', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('43dba676-68b4-5773-8228-7979cf12c85d', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('9043df91-4f18-53fc-ba82-27d15954add1', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('83c6f205-f380-534c-939e-831cf8781955', '1579c23e-77e0-5c54-8be4-ff1ee02b19c6'),
  ('d1b89d9f-6ee5-5534-8061-e83fcd37acaa', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('388234d4-532d-57e0-82b3-38b152857bef', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('87bdcbba-f849-5dd0-94ba-e9b4f0d26f6c', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('c3ec2102-5a0b-5d69-b14e-8a01ffd59427', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('d63350ce-58fb-5621-a6d2-7c08dcaa58f8', 'ad7dd9a6-dfd0-5f19-935a-fc7b79ec32b1'),
  ('0c9a4278-0e25-5e01-8f01-43017110363d', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('7a698f06-b9d2-56cb-889d-4deb39542a87', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('6c39d9b6-8fdf-5f80-a245-67ebb3bbf5d5', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('79097100-a230-5cb4-8f08-a2e095003c7e', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('89ddee8d-2bea-51ba-8ba8-f074966742d9', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('8da4805f-6fc3-59c8-a4fa-974f3a4a85d0', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('3de3c855-46eb-5b2a-8118-8fc7161576de', '60f75ec7-e452-5c49-92b3-2234f3d0a446'),
  ('d09563a1-7134-57aa-819b-0586b89dd65e', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('8da7002b-399f-5756-8f9c-8a91698dfbee', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('bc9734ac-3313-5555-b8b4-9c406a4cb2b5', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('420947a2-20ba-529b-9f60-1bca84bcc558', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('72ccc425-5f84-577d-a4e1-9a57df7fd5bd', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('5ec64ec3-2e31-5a78-a985-77f8dac64934', '27bf4b5a-1184-5d7c-b8f5-5338b2084be3'),
  ('6140783a-25e6-532c-a482-fcaadb9709d0', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('06edd393-68a3-53c0-8132-19a0294c5697', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('52e82822-1bfa-5074-8731-1417b39d49f9', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('8a37edf5-5db5-52de-89a7-8e2c4e053a97', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('d8d086a3-d2a9-5ffc-b8b3-1ced7b044b1e', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('79e58561-da7c-55ca-8399-6525ff135e66', '9174b61a-9f66-5109-8f9b-1f4ae557479e'),
  ('3ddf3b64-843b-53bc-a55c-fd14187d21eb', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('6c71ba03-db43-59e7-8657-b7002d2afc97', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('d1804c1c-0d96-5139-92e9-9fbadb751e12', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('27289de0-d5c8-5ce7-ab27-6203e149d41d', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('2b861996-7cd8-5c22-af6f-60b1f274f6c6', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('d31817d0-50f0-553c-82e8-ef8efc14d779', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('8e97e00e-3548-59d2-bd2d-a5de0e2f2f8a', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('5860fbf9-8c82-58d4-89fa-cb7672d16147', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('ccbfb5c8-6f9f-5fe6-b57f-1dba96e10f72', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('08bbaea3-51aa-5483-a23d-e482575e3945', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('9a342891-981a-5eea-88a3-9fc500a667cc', 'a405602b-1d7b-5758-b362-ed8942352a2b'),
  ('19cbdbc1-c740-504e-811c-c96f5d2542b2', '50db485c-2413-54b7-b925-f08b068d922f'),
  ('9bcd93a4-d6e7-5f21-9835-df7fb8502fdc', '50db485c-2413-54b7-b925-f08b068d922f'),
  ('0c520037-fcb4-5c5f-bc8d-1997463b3ab4', '50db485c-2413-54b7-b925-f08b068d922f'),
  ('51433aae-187a-5ea4-b4a3-22a32afd4297', '50db485c-2413-54b7-b925-f08b068d922f'),
  ('b5a014d3-a68b-59ca-86eb-0ba04e9eb06d', '50db485c-2413-54b7-b925-f08b068d922f') on conflict do nothing;

insert into public.relation_types (id, slug, name, forward_label, reverse_label, is_symmetric, is_one_to_one, spelling_rule, description) values
  ('5af922e3-aada-5214-98de-7f71a240ef3d', 'x_transform', 'x-transform', 'x-derives to', 'x-derived from', false, true, 'x_transform'::public.enum_spelling_rule, 'function word to x-derived content word'),
  ('d2ee5a02-f57c-53e1-ba29-da72c6d544ea', 'complement', 'complement', 'complements', 'complements', true, true, 'complement'::public.enum_spelling_rule, 'complementary yin/yang pair');

insert into public.word_relations (id, source_word_id, target_word_id, relation_type_id) values
  ('37ff0873-4af8-564f-8a04-67beabe609af', 'e25a4cb8-2be1-5255-b5ec-577a4fa81228', 'a350b031-259e-5b93-9a4b-003a26f7a39f', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('fb6903ed-f408-5999-8c15-9dcdd10236ef', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', '087526f0-3d9e-582e-b5ea-3ebfdc9d52ec', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('29e06f1e-a436-54a0-a857-c2043151d244', 'e7cec3fc-79ab-5186-adec-d16f502bdd40', 'b81b4ce7-fb4b-5143-9561-6ad8503e389e', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('cfff04bc-aa72-5b1a-8710-f4cd2085d043', 'a8b00a75-f1cd-5e4e-8364-17a318e8c2ab', 'cfee5fb5-66ed-5b39-aaa4-7617feb92752', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('523acaa7-0e06-56a1-ab62-c0a40662f291', 'd31e84cd-7f1c-5955-9814-c621e423d9e2', 'a4960ef3-3849-5540-8b6a-6a275904609e', '5af922e3-aada-5214-98de-7f71a240ef3d'),
  ('08c2dfde-aacd-5b7b-9e86-f5a9341b9061', 'e25a4cb8-2be1-5255-b5ec-577a4fa81228', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('9fc1380c-357b-5e74-b1aa-3ecdeeeaae23', '352693c2-013f-5a0f-a91f-064199682539', 'dc223dd5-2e74-55be-b59f-a7de7a1b1f87', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('e62d85c3-3979-58cf-8536-55856358da87', '0704a540-981a-543d-af58-728900b40b55', '0f6a134e-7518-5826-9275-bdb156416b94', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('c8ef2702-cd13-5bf0-93cd-63b0312a6af5', '42a29063-dd2a-5ca8-be66-1e70c5d1f7a7', 'c64aed9d-3431-52b4-9c2f-0f739f3e8620', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('b6ed356a-1a6c-51e3-b2f3-2cff858e7157', '14e65695-8cc1-50e5-a3b3-9bc2122425b7', 'e1a0f16f-f9f5-5853-a31d-8d762a4d0f79', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('fad3055f-4a6c-58d1-ae5a-2af1a40ef1a6', '1e02cd4e-038b-5ff4-b63d-29a6e32888ec', '949b658f-1601-538a-b807-f2ee7a25d4a9', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('152583e6-8a8f-5f96-a737-017bb0df1b74', '1f7bcd8d-f217-5ce3-b11f-43baeb20c646', 'd63d7813-f24b-5198-9c1b-7ef667951e00', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('482e4448-7d51-5173-ae64-2b80e5187480', 'ff772b30-b51e-5e7b-8aab-3bd906131af8', '813ae1bd-04ef-5590-83a6-43b14869698f', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('d46968a3-3a17-5075-b64b-0dde02d01eee', '2b12bb5a-78db-5138-9244-f04ce0861f83', 'b74f6091-162f-50c7-8101-a8ef31919fbd', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('7b7d6964-51c9-5c1b-a232-69809d4b0c06', '08ef4a42-b227-52e3-b5f6-7e10b151b9ae', 'dd7679be-81da-50a3-9b5a-db05351b2a45', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('2baef780-1808-5e53-93f6-33201d36b41f', '50ca0dff-c69b-5231-9d31-81ae42ec97bb', '67c930c6-6865-503c-8508-a444b2d505d6', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('8da26394-b5a6-5854-80c5-43029c2fab80', '86ea196a-f489-5250-bb0c-321d7a154763', 'acfc270d-e572-56bc-9ce5-237e7852450c', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('6d5dd475-4a06-5c21-b2c4-8755e76db35e', '5098cc14-0330-5210-a7c7-d78baee9f83e', 'd96f8756-2d11-5379-b518-df0eb58553d9', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('d58dfd8b-056a-57ad-97ce-7b3d51f7015d', '558038c4-3e43-5378-9d34-357287c87405', '97117179-2ee3-53f0-9f8c-992024bb7194', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('bfd26942-c13f-5eac-b39c-5fd02b896964', '92d2e581-945e-5889-bbbe-410453c680b2', '645957af-ad10-5f37-94fa-ca546f2812a1', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('1adebdf8-a7bb-57ef-a7b6-9d514e42ca28', '3996fb67-1d9c-53e7-a9c6-679eaa2db17a', '3e435053-e9dd-5360-b6b2-4d4b5a0b4694', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('8277042c-f1fd-578d-a201-a03dc3128651', 'e7cec3fc-79ab-5186-adec-d16f502bdd40', 'a8b00a75-f1cd-5e4e-8364-17a318e8c2ab', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('15021a2a-e54f-5996-a8e0-5b93b2ca2877', '43f54ca0-292b-55a4-ad3d-972290a77fc7', 'd653a852-6fb8-5785-b411-6fc71f618cec', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('f0153129-ca0e-57dd-96a5-09709115a6c5', '4902539a-61c7-5895-a3ea-0c25aaa3f5b3', '1cf9a340-9378-5af0-9242-b7b5ca24f9c0', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('84c33a27-a146-5bd6-aa6a-5475685aacf0', 'c0c31010-d64e-5611-8566-f6e2bcfaef9a', '1f77c762-9602-5f46-af19-ad658ab1baea', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('f36ff457-16e8-5abf-886d-8f255046e4b2', 'e58fbe61-4a83-5138-ba99-4da7fee40042', 'f0ae6d78-857f-5fba-98f9-a36884ec80ee', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('e215347c-4ed5-5a43-9903-69c847456288', '267afa52-8df6-5768-ba73-c424050cebbb', 'b93d1a5f-1bea-588b-b81a-0da84308e09f', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('e6e826ae-e87f-598b-ab0f-b2799353b6b1', '4ab8bcf6-60e5-54cd-a0b0-7ec325c728b5', '2a6c93fc-4ee1-530c-8f0c-20ea228e96db', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('fe8992e8-f5f4-50be-8b53-4e4cc9394913', 'd8590edf-07e8-5304-9b87-d9a0493a3311', 'aed997b9-df2f-5dee-9f4e-e2e8d3267118', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('a9c47645-f315-5b0d-a496-199212b8d27f', '6c39d9b6-8fdf-5f80-a245-67ebb3bbf5d5', '79097100-a230-5cb4-8f08-a2e095003c7e', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('5e5042ee-34c1-5cde-8c04-c3aa0c771b53', '85e8cc19-25d9-56ff-86f4-bf716dfc08aa', '652f51c7-e350-5ba9-87c9-b605eb65e41b', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('177b217b-ebd9-50eb-960b-33f669a9a934', '287812e2-e316-58ca-b222-95c3f8ee6e3d', '1521aca5-099a-5871-8341-459036b9bc12', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('188c21bc-21a4-52da-a3ee-1a0e446b32f9', '6140783a-25e6-532c-a482-fcaadb9709d0', '06edd393-68a3-53c0-8132-19a0294c5697', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('7d2bda2f-c5b2-59ba-8782-05f8bfe01d73', '52e82822-1bfa-5074-8731-1417b39d49f9', '8a37edf5-5db5-52de-89a7-8e2c4e053a97', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('b635e71d-76b6-5a69-a01d-93b3df782747', 'd8d086a3-d2a9-5ffc-b8b3-1ced7b044b1e', '79e58561-da7c-55ca-8399-6525ff135e66', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('5ffc0c1d-0fc4-502a-81b9-d450c2987ae2', '57634059-9b79-53ef-9653-843eec495ae2', '2d1b6e9a-eb18-560f-87ee-975df917722b', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('907fa45a-355f-57bc-9b7a-2c1920d2ffd3', '5ec64ec3-2e31-5a78-a985-77f8dac64934', '94b0bd09-3eeb-57a4-84a0-2a45418f01c2', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('f60d4ffe-278c-50ff-b8f5-116add970918', '73427993-e099-5eeb-b550-439dbc611325', '8ce4a640-cd3d-562d-aa9b-550f2b00850b', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('9ce68158-9161-5fc1-9026-5be7066795a2', '6c71ba03-db43-59e7-8657-b7002d2afc97', 'd1804c1c-0d96-5139-92e9-9fbadb751e12', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('542e2904-ff99-549f-a8d1-427f98589ae4', '6de33131-34e9-5ec7-bdce-b895675022a6', '68245a5b-589a-5e76-9180-7b20c095f656', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('40de7135-5013-5597-9af3-e33d2703197e', '71b363c6-d936-527e-b765-46d30b1052b9', 'eb28fd53-1b36-58c1-aaae-228ccb2daf77', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('bef1897c-3782-5312-8a90-b2411e41b7fe', '2b4cd4ac-6427-54ab-aee8-26f3a12559d0', 'd7011621-4f4a-5431-a1d6-51152f63e873', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('55a85181-c3ee-5cc7-9de9-601b30ecb913', '1f8b8898-36f6-53f3-aeaa-93309e70f281', '75a7c278-e028-58f8-a1dd-eebb02f8d6cb', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('e687a34c-9f45-5bc4-a987-5df0266435c1', 'b96396d8-b3b3-579e-803e-6b8bff7c51ff', '8617a6ef-ccb7-56a2-bfec-573b69e83150', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('00ebb3e7-abcf-5738-ad59-03c384d85db1', 'b38f609c-5b1d-5e7d-b1db-af2ced641e70', 'ebf20177-f66b-529d-8920-6fcbfb6f4d09', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('2ef0b3af-49c7-5b3c-84d3-2a34ca7f1e8b', '78b95650-bc07-5bfb-baa9-428386966629', '7800fc91-aa37-551f-8f7f-1846f3b966e4', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('d8960870-1160-53cf-89a5-4e9cf555365a', '9fd8a145-611f-5fc7-b03c-76004c112200', '0e091c71-d4f9-5179-ba24-1bfe6fd28518', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('49ff2720-0ba6-51ac-947b-50b1e3caf688', '966f40aa-fd37-5429-81bc-a2d668f11328', '67c72c03-fad3-5049-8e76-6961780d76e9', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('4551d97c-3c15-54c7-8f62-657ea53619d1', 'a350b031-259e-5b93-9a4b-003a26f7a39f', '087526f0-3d9e-582e-b5ea-3ebfdc9d52ec', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea'),
  ('1eef6c15-e926-5fa3-ab78-5371745c394a', 'b81b4ce7-fb4b-5143-9561-6ad8503e389e', 'cfee5fb5-66ed-5b39-aaa4-7617feb92752', 'd2ee5a02-f57c-53e1-ba29-da72c6d544ea') on conflict do nothing;

insert into public.examples (id, formula_tokens, english, tokipona, ithkuil, sort_order) values
  ('46642cbe-5b98-5279-84e2-6bc8b8f87b1e', '[{"type":"word","word_id":"50ca0dff-c69b-5231-9d31-81ae42ec97bb"},{"type":"word","word_id":"e25a4cb8-2be1-5255-b5ec-577a4fa81228"},{"type":"word","word_id":"85e8cc19-25d9-56ff-86f4-bf716dfc08aa"},{"type":"word","word_id":"6adf6378-e3a0-5205-b6c0-b9c068de4e7f"},{"type":"word","word_id":"5e5757a1-8196-55c6-b9ee-a09e445b745a"},{"type":"word","word_id":"d8abb6b9-de37-5da9-b0e0-1ab46663df9a"},{"type":"word","word_id":"9d67d8a7-6b86-53d7-8a03-51139cd477be"},{"type":"word","word_id":"71b363c6-d936-527e-b765-46d30b1052b9"},{"type":"word","word_id":"607fda78-f52a-5e90-af3c-6943fe98bfd4"},{"type":"word","word_id":"50ca0dff-c69b-5231-9d31-81ae42ec97bb"},{"type":"word","word_id":"385c3f78-c09a-587b-9c5e-393314e9abd4"}]'::jsonb, 'i gave my friend the book.', '', '', 1),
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
  ('f31fcb03-b5a2-5bdf-ac97-17786294c9be', 'e25a4cb8-2be1-5255-b5ec-577a4fa81228', '46642cbe-5b98-5279-84e2-6bc8b8f87b1e', 'case.nominative.agent'),
  ('55c3abfd-1116-5031-bb12-2ce7b9d91a17', 'e25a4cb8-2be1-5255-b5ec-577a4fa81228', '41ba6ce4-4a3f-5930-b54d-6fc5dcfc9078', 'case.nominative.actor'),
  ('c592c74c-41e8-5317-9b5c-f3c2e7f694bd', 'e25a4cb8-2be1-5255-b5ec-577a4fa81228', 'aac8b81b-c3cc-508e-a63c-828da2084ac0', 'case.nominative.comparee'),
  ('318ea3c9-0659-5e89-8e3b-3ca2d55f3690', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', '7c54ad54-d15b-568d-97a0-5ce8b2b49b85', 'case.accusative.patient'),
  ('fd09c634-2acb-5f34-94e8-8c931e7ccf5c', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', '46642cbe-5b98-5279-84e2-6bc8b8f87b1e', 'case.accusative.theme.transferred'),
  ('069da4b8-556c-548b-80ce-b6a4dbefd2e3', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', '5643f342-c515-576f-8bc7-bc1bd1be229f', 'case.accusative.theme.stimulus'),
  ('c7c26ae9-a702-5d02-a32d-659cf830272b', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', '61e635ec-c258-577f-b466-7a8a0217e81a', 'case.accusative.subject.stative'),
  ('400dae64-10a3-54ab-a7ad-5872236fa078', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', 'b6bd3dbf-6b81-57f1-93a4-3deca0677228', 'case.accusative.subject.process'),
  ('8b57ca3b-a454-5941-b44a-bd6e52493886', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', 'aac8b81b-c3cc-508e-a63c-828da2084ac0', 'case.accusative.standard'),
  ('47a859d3-f7f5-5709-a8d3-9d2ddb953e84', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', '10e4f2f6-3822-517f-a6ad-1aa315880acf', 'case.accusative.clause.object'),
  ('c93fefcf-b10f-5e28-9016-1b097e35e80a', '385c3f78-c09a-587b-9c5e-393314e9abd4', '46642cbe-5b98-5279-84e2-6bc8b8f87b1e', 'case.recipient.transfer'),
  ('d47327bf-f5a3-5278-9b7c-c3518dc4ec26', '385c3f78-c09a-587b-9c5e-393314e9abd4', 'af4a228f-87b8-5582-be7d-69f486bbad05', 'case.recipient.communication'),
  ('80deed25-ca12-5c40-b8c9-c19a5d533a93', 'bf8b909b-6216-5097-bf8b-ba4df8eee5de', '55a43acd-d70e-5c27-bf92-4937ba113e4a', 'case.beneficiary.benefit'),
  ('0922d20b-9442-5830-bb18-98d0b6193a7b', 'bf8b909b-6216-5097-bf8b-ba4df8eee5de', '1d917dc0-dcc9-5216-abbc-b9d390ed81e6', 'case.beneficiary.proxy'),
  ('3bf9de51-b58e-53fd-932e-380f65b157f5', 'a566ed99-f049-5673-9275-8022e5d6d42f', 'af4a228f-87b8-5582-be7d-69f486bbad05', 'case.topic.discourse'),
  ('237a0a7b-7792-5495-8238-2be2299a1e5a', 'a566ed99-f049-5673-9275-8022e5d6d42f', '390d667b-6835-5dd5-aea4-7137d229bc2d', 'case.topic.cognition'),
  ('7b73bdd3-76d9-58c2-90b5-9374789ed23c', '21fde7d2-0cba-5d69-8158-145255ec887b', '5643f342-c515-576f-8bc7-bc1bd1be229f', 'case.experiencer.perception'),
  ('682ff950-3c8e-5c32-9209-e9a02167f5a1', '21fde7d2-0cba-5d69-8158-145255ec887b', 'e39b7646-1016-50f6-84aa-c53827d2264f', 'case.experiencer.emotion'),
  ('ac54995b-3463-51a0-aaaf-189cd41a6e45', '21fde7d2-0cba-5d69-8158-145255ec887b', 'f4018f5c-da18-5ccf-bd49-9c22336bd0ec', 'case.experiencer.sensation'),
  ('75d68fff-bb5d-5180-99b3-0bbb1a2ae556', '9b70fb83-02e9-52b7-af62-981e060dc544', '044b7787-4cd4-5e0a-bb96-7422ccdb5b88', 'case.locative.spatial'),
  ('7cd3a7dd-6a5d-58fa-af48-d6c3a37b87a6', '9b70fb83-02e9-52b7-af62-981e060dc544', 'b208b8db-0aba-5e17-9665-9700689ac327', 'case.locative.temporal'),
  ('71419c5b-7263-56b4-9c9b-6dab2dcbd7d0', '9b70fb83-02e9-52b7-af62-981e060dc544', '12e9805c-0bc2-587c-8578-e89a401cac47', 'case.locative.discourse.concurrent'),
  ('964c85b6-1cca-52f5-b77a-fb22721c1169', '2ab47e9d-2024-58ee-8e3b-5d6af200d2bc', '1d95b18d-f527-568b-82b1-034a9f7d31ef', 'case.extent.spatial'),
  ('5349cd6e-b792-5d1a-b095-f1a06d26958f', '2ab47e9d-2024-58ee-8e3b-5d6af200d2bc', 'e682c5ff-729f-57d8-92c3-d007493c8fda', 'case.extent.temporal'),
  ('a48d6f23-4c41-5ee2-949d-8c7c4ac739d5', '352693c2-013f-5a0f-a91f-064199682539', '26c5fec5-63f4-591e-9345-ee119550c477', 'case.ablative.spatial.origin'),
  ('c3a29bcf-a879-501a-9d57-65b60a062546', '352693c2-013f-5a0f-a91f-064199682539', '4a961e39-f3d0-54c4-b694-a44aa9912575', 'case.ablative.temporal.start'),
  ('7bfb506a-52e4-5753-9dc7-c6d9557d8943', '352693c2-013f-5a0f-a91f-064199682539', '190e7b92-6252-5f14-9929-47947ebab656', 'case.ablative.state.origin'),
  ('e02bc3fa-2538-5aec-95b4-9c267865a02f', '352693c2-013f-5a0f-a91f-064199682539', '72ece87f-330d-5460-8857-ebfa69978b72', 'case.ablative.discourse.sequence'),
  ('7487f0f4-7e3d-530c-b5de-7c698a4fb722', 'dc223dd5-2e74-55be-b59f-a7de7a1b1f87', '26c5fec5-63f4-591e-9345-ee119550c477', 'case.allative.spatial.destination'),
  ('fec7ecfb-1bd1-55cd-b3f5-f6a30a92fe16', 'dc223dd5-2e74-55be-b59f-a7de7a1b1f87', '6691d074-6510-573e-99fd-a966339612c5', 'case.allative.spatial.direction'),
  ('a07d7531-e462-5c6e-be1c-908405d7aa30', 'dc223dd5-2e74-55be-b59f-a7de7a1b1f87', 'd5708e4c-788d-5161-b333-2c7635d3d9f2', 'case.allative.temporal.end'),
  ('7c5246e2-d79e-55b2-9960-b3f7c8ae2acf', 'dc223dd5-2e74-55be-b59f-a7de7a1b1f87', '190e7b92-6252-5f14-9929-47947ebab656', 'case.allative.state.result'),
  ('973aa94a-6c29-541f-bf3d-8d09b80ff735', 'dc223dd5-2e74-55be-b59f-a7de7a1b1f87', '375fabec-2964-57fb-aa6d-aaf9d05fda98', 'case.allative.exchange.gain'),
  ('48f8bdd8-da8e-5335-ae08-2a98e103d115', 'dc223dd5-2e74-55be-b59f-a7de7a1b1f87', '2af5867c-b793-55ba-9fa2-087b7518b611', 'case.allative.discourse.endpoint'),
  ('15428628-261f-5e8a-abcb-d9358268d46f', 'f5f0915f-02b4-5c1c-a0c4-2f69cd159b80', '41934d57-62ea-5926-a6ba-d8c67c458536', 'case.perlative.spatial.path'),
  ('8522580d-7eb2-596f-8938-c6fa0f5446db', 'f5f0915f-02b4-5c1c-a0c4-2f69cd159b80', 'd11dddf0-6d78-5191-9b35-0aa22554b25e', 'case.perlative.channel'),
  ('213258c6-132f-5120-af93-3e48d6cef605', 'fb3c837d-e263-5faf-8019-164645838de1', '41ba6ce4-4a3f-5930-b54d-6fc5dcfc9078', 'case.manner.quality'),
  ('362c9ee3-75ee-56ab-8f97-14e05ed6fbbc', 'fb3c837d-e263-5faf-8019-164645838de1', '788b1e46-76c8-51e7-9f16-10a51dc1c884', 'case.manner.similative'),
  ('f6e91107-b2a6-5728-bf9c-88c034006617', 'f849d7a9-f3fb-566b-aa1b-18f549e839e5', '37586e3b-ea9c-5de7-b2ce-513650c7caaa', 'case.instrumental.tool'),
  ('f1dee2db-d68e-5971-a22c-dc4b36b99e26', 'f849d7a9-f3fb-566b-aa1b-18f549e839e5', '5607db84-a840-5b9e-bdbe-b2f21c39b783', 'case.instrumental.means'),
  ('0682d6d6-b4da-56ae-a4b4-2879a98923bc', '0704a540-981a-543d-af58-728900b40b55', 'ef573f1e-24c5-51e4-8b4d-382a1aa2761b', 'case.comitative.companion'),
  ('effaefd7-33fa-5378-af80-6a0be02b7557', '0704a540-981a-543d-af58-728900b40b55', '42e4aa76-b531-5928-bc58-7d5fde899139', 'case.comitative.accompaniment'),
  ('79e8afb8-181e-59d2-8e48-c282d8940f25', '0f6a134e-7518-5826-9275-bdb156416b94', '578cefc1-87d2-5753-a041-20c7bad7572a', 'case.abessive.absence'),
  ('3b95de17-a9ed-57cb-ad01-f650b69a0c21', '0f6a134e-7518-5826-9275-bdb156416b94', 'c47e1caf-66a3-56dd-bf04-f92c14094351', 'case.abessive.exclusory'),
  ('f0df4184-d0ca-5b2a-8f3d-b1e59600b7c5', '42a29063-dd2a-5ca8-be66-1e70c5d1f7a7', '5c323e84-314e-5d7b-8ca7-abed24e01dec', 'case.causal.cause'),
  ('0b37720e-855f-581c-af46-d5497e41763f', '42a29063-dd2a-5ca8-be66-1e70c5d1f7a7', '5285ab51-bfea-57c7-aea7-aa5fbff7a2e3', 'case.causal.reciprocity'),
  ('f3bdd1de-aaaa-50c4-a132-0bc405cf93e9', '42a29063-dd2a-5ca8-be66-1e70c5d1f7a7', '403e60af-ffc9-57ca-b87e-527a4d203214', 'case.causal.discourse.consequence'),
  ('0ab69c15-464d-5560-967a-7b470813e1e9', 'c64aed9d-3431-52b4-9c2f-0f739f3e8620', 'ad5dbe53-43d0-54a0-9d98-c6a16221adb2', 'case.purposive.goal'),
  ('2ee1f550-3307-5602-91f7-8b33c6166863', 'c64aed9d-3431-52b4-9c2f-0f739f3e8620', 'decd32e7-3239-586e-9615-71ac2df478d8', 'case.purposive.discourse.purpose'),
  ('59662eaf-18c9-5edd-8670-52da760b89a1', '14e65695-8cc1-50e5-a3b3-9bc2122425b7', '8c49f2e0-d1a1-58f0-966d-18b88b8aa1d3', 'case.conditional.condition'),
  ('20e70cea-5290-5fbb-998e-56593f70554c', '14e65695-8cc1-50e5-a3b3-9bc2122425b7', '17029870-6b98-5497-88ee-90c06391d2f5', 'case.conditional.discourse.condition'),
  ('8677243a-482e-5d6b-ab78-c105a596d281', 'e1a0f16f-f9f5-5853-a31d-8d762a4d0f79', '8d879ac8-5c9a-54dc-afa0-cdeae4fd598c', 'case.concessive.obstacle'),
  ('d9e1b09a-3cfd-59a0-932e-0f9c016fb5b3', 'e1a0f16f-f9f5-5853-a31d-8d762a4d0f79', 'b7752557-6b1a-57e7-80a3-5264dd018281', 'case.concessive.discourse.contrast'),
  ('7448a97f-2aed-55a8-bf33-da21dbeaa8ae', 'dab5a9d8-ea39-5dee-861f-e4b8b4ed3ba9', '0e4241ba-d7a8-57c7-b94e-9d8313e25f2d', 'case.vocative.address'),
  ('bd4468e7-d89b-5b9a-82e2-0f12ec7ef12e', '98980b3b-3780-5f18-99f5-2ae5cbbf3900', '4f4c0589-8540-5134-b10b-e5746750e8f6', 'case.affective.attitude'),
  ('5bf438db-ccd1-5b21-bd0d-58b6f83459ac', 'cef6c3ff-f84c-5791-a616-f7ce11e7d0fb', '550ee517-2f23-5e09-8749-7d2ac53e154a', 'case.assessive.evaluation'),
  ('3e36d2f6-4d64-551d-8c00-7a709739b0f8', '7d9a1298-5cb4-5b30-a7c3-6d2b6d7b98a5', 'ee2970b6-a5cd-5c05-b027-d4dc680073ae', 'case.essive.capacity'),
  ('9aa06a33-9335-5a74-b5c9-95d51c4f1745', '7d9a1298-5cb4-5b30-a7c3-6d2b6d7b98a5', 'c0b31ec1-a653-51a3-b55a-8e880f102cfd', 'case.essive.stage'),
  ('b1c6fc13-d2a4-58df-b650-68c15c771f57', '32b375f6-ab7f-513b-99a3-7860f73f9f0e', '4b3a3fa9-21be-5728-9045-209ab9daf2f4', 'case.perspective.viewpoint'),
  ('295223e2-9fbd-5505-849b-7be261ce2d17', '32b375f6-ab7f-513b-99a3-7860f73f9f0e', 'bc943345-93fb-5355-93ca-bcf31e53a582', 'case.perspective.domain'),
  ('22fdef68-b7bc-503d-9308-3b188d315af5', '7404e554-1427-5105-8610-83f544a88426', '397c1f17-3095-5d38-a1c0-6b8721b3b75f', 'case.substitutive.replacement'),
  ('d2ada84a-1c14-56d3-a5ed-0b0608f1e26c', '7404e554-1427-5105-8610-83f544a88426', 'a4070f46-2437-54b5-9f32-9b4d6658693c', 'case.substitutive.discourse.alternative'),
  ('a9a9c71a-53ab-5752-b8fd-7ca23440166c', '116cea31-d265-5ff6-a627-283fb136a6e6', 'c7c2a0ba-a750-5e94-9768-0da5df4da543', 'case.consumptive.fuel'),
  ('cef6a8ab-4b99-58af-969b-25e56f300c42', '116cea31-d265-5ff6-a627-283fb136a6e6', '34ab1b2d-e970-54ee-a59f-745ee45f9497', 'case.consumptive.material'),
  ('38bbef30-10ca-5863-9b65-3fe38e500b8a', '116cea31-d265-5ff6-a627-283fb136a6e6', 'e0e94ca7-937b-5c57-8430-2323bdd4a2c8', 'case.consumptive.expenditure'),
  ('44559fe9-1ea3-531e-84c0-9606e67051f5', '116cea31-d265-5ff6-a627-283fb136a6e6', 'ecfef249-40d1-5775-b5fe-1e3f86a0f6cb', 'case.consumptive.trade.away'),
  ('daad6dd0-b0eb-58ec-acd5-01b05c9c279a', '116cea31-d265-5ff6-a627-283fb136a6e6', 'cbf38ed3-d8e7-5fd8-986a-62a9d6ca9f55', 'case.consumptive.sustenance'),
  ('953f8973-0bc9-57b0-906c-5084fcd217ec', 'e25a4cb8-2be1-5255-b5ec-577a4fa81228', '89912f9c-2725-5d2a-a18b-9f1c073661c4', 'case.nominative.agent'),
  ('7f1be630-eea9-5e63-9449-ad02f6f42843', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', '89912f9c-2725-5d2a-a18b-9f1c073661c4', 'case.accusative.theme.stimulus'),
  ('bc721555-5cc8-55e6-aa12-e1228486adde', 'e25a4cb8-2be1-5255-b5ec-577a4fa81228', '700da99b-b817-5f51-84f5-3e30a8b7c592', 'case.nominative.agent'),
  ('7cf9c493-c3f9-57e4-a214-4a42fecce63a', 'd8abb6b9-de37-5da9-b0e0-1ab46663df9a', '700da99b-b817-5f51-84f5-3e30a8b7c592', 'case.accusative.theme.transferred'),
  ('9855136f-b26c-5862-a877-c735775362ba', '116cea31-d265-5ff6-a627-283fb136a6e6', '700da99b-b817-5f51-84f5-3e30a8b7c592', 'case.consumptive.trade.away') on conflict do nothing;

insert into public.pages (id, slug, title, body_md, sort_order) values
  ('8b47e09f-cdce-5543-a78b-0b8c6d1abc68', 'about', 'about', 'todo', 1),
  ('52e4d411-b38b-5502-85f1-8cb4efe06ccc', 'structural-overview', 'structural overview', 'todo', 2),
  ('3d65a26d-80f9-5a68-9943-b49e25c0a4f0', 'sounds-and-writing', 'sounds and writing', 'todo', 3);

commit;
