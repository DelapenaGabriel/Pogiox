
INSERT INTO public.quiz_packs (id, title, description, category, image_url, question_count)
VALUES ('65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Guess the Logo', 'Identify the famous brand from its logo alone! No words allowed!', 'Logos', 'https://logo.clearbit.com/apple.com?size=400', 156);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('5875f2e1-778d-4ed3-8a36-a168e6528dc2', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/apple.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('986548d9-b2c1-4b66-b2cc-4e3bcca3c4f6', '5875f2e1-778d-4ed3-8a36-a168e6528dc2', 'BMW', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('80fc418e-9476-4e26-82d0-2b5b4ffe52d1', '5875f2e1-778d-4ed3-8a36-a168e6528dc2', 'Apple', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7cf0b4a0-83b1-4b95-9508-46073e0c19ae', '5875f2e1-778d-4ed3-8a36-a168e6528dc2', 'Macy''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9827339c-8ce1-47e0-8f57-23906adef3b1', '5875f2e1-778d-4ed3-8a36-a168e6528dc2', 'SpaceX', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d1d00d2b-e366-4097-b65e-8fdac6ff63f5', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/google.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('be0b5b9b-3a06-46b7-b469-e8a14e0397c7', 'd1d00d2b-e366-4097-b65e-8fdac6ff63f5', 'Vans', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c3256880-6f6b-41ff-a6a2-566a301d5b60', 'd1d00d2b-e366-4097-b65e-8fdac6ff63f5', 'Spotify', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('009c6e1e-f3b9-43bd-b013-7ad680061478', 'd1d00d2b-e366-4097-b65e-8fdac6ff63f5', 'PayPal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('bdd185a3-7c33-4ea1-a9c8-6c25ce20ed6e', 'd1d00d2b-e366-4097-b65e-8fdac6ff63f5', 'Google', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('483c5012-6514-43ae-865d-546f0a344244', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/microsoft.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7f26c9ba-f99d-43ab-b281-d918e9c56c6d', '483c5012-6514-43ae-865d-546f0a344244', 'Figma', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('131118d8-11f4-41de-9f94-eda3e589eb05', '483c5012-6514-43ae-865d-546f0a344244', 'Microsoft', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b87b0331-c3a5-48ce-90e7-f29b77daced9', '483c5012-6514-43ae-865d-546f0a344244', 'DoorDash', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('47c4d4c5-50c3-431d-af3c-bc7710367345', '483c5012-6514-43ae-865d-546f0a344244', 'Toyota', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('cfa40cfc-6a25-4c17-8229-f67cf5983237', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/amazon.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d8c9d330-533c-4ccc-9124-c6330e9cc880', 'cfa40cfc-6a25-4c17-8229-f67cf5983237', 'Amazon', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9a76a5e4-eee3-41a8-8d34-3c2ae5193815', 'cfa40cfc-6a25-4c17-8229-f67cf5983237', 'Bumble', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('592e2b57-6d3e-41f6-ab7e-54f86c9ae0f8', 'cfa40cfc-6a25-4c17-8229-f67cf5983237', 'Meta', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5fb338bc-77ef-4eba-9a05-676925abb006', 'cfa40cfc-6a25-4c17-8229-f67cf5983237', 'Starbucks', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('ebdccc8e-3894-4c84-9414-b7cee9e07962', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/meta.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('bb0c247a-ac6b-459c-9a0f-e47f44dcca2e', 'ebdccc8e-3894-4c84-9414-b7cee9e07962', 'Coca-Cola', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e511a5e0-b795-47f1-97df-c78c4684a4c2', 'ebdccc8e-3894-4c84-9414-b7cee9e07962', 'H&M', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('55d44314-697c-48b8-937d-c2afcf9ff7d0', 'ebdccc8e-3894-4c84-9414-b7cee9e07962', 'Starbucks', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fb008250-b90d-4cda-9234-206b2da3f70f', 'ebdccc8e-3894-4c84-9414-b7cee9e07962', 'Meta', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('37c155b2-4f31-401d-9157-b46998861d8a', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/facebook.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('15074fce-6617-448a-a194-620451706525', '37c155b2-4f31-401d-9157-b46998861d8a', 'HP', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e8117629-3e2e-4a44-8236-91490e539bb2', '37c155b2-4f31-401d-9157-b46998861d8a', 'Adidas', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aee43c40-62b1-4e34-8175-577833236f3a', '37c155b2-4f31-401d-9157-b46998861d8a', 'Louis Vuitton', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('32101a4b-3438-4f41-91af-7c638417848a', '37c155b2-4f31-401d-9157-b46998861d8a', 'Facebook', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('14e60a3c-e708-4380-9c9c-284f524e7451', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/instagram.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e9bbb212-c081-47f8-b016-f36539555f8e', '14e60a3c-e708-4380-9c9c-284f524e7451', 'Riot Games', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a9522f80-0372-4a26-8caf-11028b08d7bd', '14e60a3c-e708-4380-9c9c-284f524e7451', 'Ulta', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('703efcd6-e513-474a-a19c-8e33acd51f67', '14e60a3c-e708-4380-9c9c-284f524e7451', 'Instagram', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('55436769-5768-4e44-be69-102382e7aa01', '14e60a3c-e708-4380-9c9c-284f524e7451', 'Papa John''s', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('de3cfc00-38e1-4c35-b229-6d95941fda23', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/x.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('641e1579-94d8-4b0e-a43e-0c2b52e852f3', 'de3cfc00-38e1-4c35-b229-6d95941fda23', 'Hulu', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('07e7c613-71c5-4042-9f43-740988206d36', 'de3cfc00-38e1-4c35-b229-6d95941fda23', 'X (Twitter)', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e7c0694b-ac5b-4ea1-bf55-782d9d6c7934', 'de3cfc00-38e1-4c35-b229-6d95941fda23', 'Dropbox', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a928261e-925f-4fb7-b0a7-40c1bf952f48', 'de3cfc00-38e1-4c35-b229-6d95941fda23', 'Lamborghini', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4ed45a3f-95d2-4fdf-bf52-06a61511524c', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/linkedin.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('db080db5-4869-4c7a-8788-10c4c66a77a8', '4ed45a3f-95d2-4fdf-bf52-06a61511524c', 'Lyft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b46a8a0a-6f06-4df2-a71a-a555c85bf455', '4ed45a3f-95d2-4fdf-bf52-06a61511524c', 'LinkedIn', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('80214bcd-bbc4-4a74-8b05-65705afd97b7', '4ed45a3f-95d2-4fdf-bf52-06a61511524c', 'Ford', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2e711d08-e381-4314-acde-7dd7f6d8ab41', '4ed45a3f-95d2-4fdf-bf52-06a61511524c', 'Volkswagen', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('148bb83f-1bca-43df-8592-9af8209ca762', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/snapchat.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b40692a7-a289-4197-a6da-5530b6bee1eb', '148bb83f-1bca-43df-8592-9af8209ca762', 'Lamborghini', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7f37b3e7-5619-4485-b020-71134da04c73', '148bb83f-1bca-43df-8592-9af8209ca762', 'Burger King', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('09804632-2ef1-4059-a000-29159a2575b4', '148bb83f-1bca-43df-8592-9af8209ca762', 'Snapchat', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4e894767-3570-4c9f-9e80-9bda012050d1', '148bb83f-1bca-43df-8592-9af8209ca762', 'Jeep', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('3b8091bc-871d-43fe-abe9-db2ff11a757d', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/tiktok.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b926e2fa-d660-4b9b-9d3d-962d71bb2af7', '3b8091bc-871d-43fe-abe9-db2ff11a757d', 'Kia', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2326865d-3553-414a-a2a9-f4ab0cff028f', '3b8091bc-871d-43fe-abe9-db2ff11a757d', 'Nike', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f6bef931-45f8-419c-b312-992dfab91afb', '3b8091bc-871d-43fe-abe9-db2ff11a757d', 'TikTok', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a1c2ed1c-eaba-4b13-bbdf-30130c4211fe', '3b8091bc-871d-43fe-abe9-db2ff11a757d', 'Chevrolet', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('35851bd7-5db8-4134-b094-b0288e5c846c', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/pinterest.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('45f17d43-07ae-4d60-9d80-407635dcc5d3', '35851bd7-5db8-4134-b094-b0288e5c846c', 'Pinterest', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0159696f-bf41-4c78-92bf-3d3b9abc0f66', '35851bd7-5db8-4134-b094-b0288e5c846c', 'Universal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2d31b6ce-e9e6-4c0b-9740-bd0d574e8b9c', '35851bd7-5db8-4134-b094-b0288e5c846c', 'Tinder', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('73810c4c-1c7d-4d82-bf60-03ca35d8734c', '35851bd7-5db8-4134-b094-b0288e5c846c', 'Capital One', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('1657de06-ad93-4d3e-80a9-782f8b231494', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/reddit.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c802c677-5b6f-4ecf-855d-31d5388a4826', '1657de06-ad93-4d3e-80a9-782f8b231494', 'Reddit', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4561ebc5-0706-49aa-b6e1-a3397cd14e0c', '1657de06-ad93-4d3e-80a9-782f8b231494', 'Figma', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('56f0e417-5273-4131-bd1f-aea49fdc1f48', '1657de06-ad93-4d3e-80a9-782f8b231494', 'Zara', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1622eb0d-1336-4091-bec5-7202544243ca', '1657de06-ad93-4d3e-80a9-782f8b231494', 'Costco', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('19daa5c9-ae6d-4347-950e-750268464dc4', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/netflix.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ea75ea67-893e-4804-bbaf-2eac05d6f8cb', '19daa5c9-ae6d-4347-950e-750268464dc4', 'Netflix', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c80bba07-c04d-4084-9c4d-120e5ce254a8', '19daa5c9-ae6d-4347-950e-750268464dc4', 'Chevrolet', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('78add205-5a9e-4cc3-8e66-9a6a684762fd', '19daa5c9-ae6d-4347-950e-750268464dc4', 'WhatsApp', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e3e8667c-15f7-4d6a-91f8-9c51edf3b984', '19daa5c9-ae6d-4347-950e-750268464dc4', 'Subaru', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d3ca2f59-ca44-422c-ad84-45fc7ca1a4a8', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/spotify.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c3c9289d-8f7a-4a9e-8f7a-693cbc90ed94', 'd3ca2f59-ca44-422c-ad84-45fc7ca1a4a8', 'Shopify', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9a96b10d-7ea8-4eca-95ff-b30617bd063d', 'd3ca2f59-ca44-422c-ad84-45fc7ca1a4a8', 'Spotify', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1adc3132-8785-407b-8f47-e06a69aa5500', 'd3ca2f59-ca44-422c-ad84-45fc7ca1a4a8', 'LG', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0ac3f3df-2493-488d-8c95-c9ecdc5d9326', 'd3ca2f59-ca44-422c-ad84-45fc7ca1a4a8', 'American Express', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('57f08b99-9f34-48d5-9065-c21f4d4947ad', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/discord.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0170adfd-05fe-45f0-8d33-20d093173154', '57f08b99-9f34-48d5-9065-c21f4d4947ad', 'Disney', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ba77ef22-59c6-46db-bd24-995c01265d20', '57f08b99-9f34-48d5-9065-c21f4d4947ad', 'Monster', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3aa2cc7a-f187-47d2-a573-e32c321542a8', '57f08b99-9f34-48d5-9065-c21f4d4947ad', 'Discord', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4cd51cb6-5f2c-4a22-8d4b-983f923f3d83', '57f08b99-9f34-48d5-9065-c21f4d4947ad', 'Target', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('3d98988e-48b2-458b-bd15-e60e9c0c4b22', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/twitch.tv?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5e526095-df66-4a76-9244-de3bd82d3476', '3d98988e-48b2-458b-bd15-e60e9c0c4b22', 'Mercedes-Benz', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('28d5c8c2-f8eb-4981-9ea8-29fc4f6ce41b', '3d98988e-48b2-458b-bd15-e60e9c0c4b22', 'Lyft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0a57dbef-9a5f-4bd1-a035-4e52abd0a36c', '3d98988e-48b2-458b-bd15-e60e9c0c4b22', 'Xbox', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0ad216ce-bb37-469f-b549-568071f1f4b4', '3d98988e-48b2-458b-bd15-e60e9c0c4b22', 'Twitch', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('53df0205-32a1-421c-ac7c-75e57ea4f635', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/dropbox.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b8c8d83c-6952-4272-8e90-1ab1cc8fa086', '53df0205-32a1-421c-ac7c-75e57ea4f635', 'Kia', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('efce45c8-e6ad-47ea-b61e-7da6f2d9c588', '53df0205-32a1-421c-ac7c-75e57ea4f635', 'Universal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('27eb9804-2804-4dd0-a4fb-09f2297a5f1b', '53df0205-32a1-421c-ac7c-75e57ea4f635', 'Levi''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('58aeb0e2-3fe6-4fab-8c1d-35d3ec83ceb5', '53df0205-32a1-421c-ac7c-75e57ea4f635', 'Dropbox', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('78dd8fb5-844e-4605-b6c2-6d51fe63cfbe', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/slack.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('566ff585-1a2c-471f-961d-d906613c1417', '78dd8fb5-844e-4605-b6c2-6d51fe63cfbe', 'Ubisoft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('750f7b17-03d3-434c-b031-0b8cad9724a9', '78dd8fb5-844e-4605-b6c2-6d51fe63cfbe', 'Hyundai', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('54f67269-4271-4e42-bf1e-7e08a06afc51', '78dd8fb5-844e-4605-b6c2-6d51fe63cfbe', 'Slack', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8c27f617-b1c7-4a5c-bf53-d2111d50912f', '78dd8fb5-844e-4605-b6c2-6d51fe63cfbe', 'Stripe', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('bfb6c1df-023f-44a8-8fec-8dcf58c5ce2f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/zoom.us?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d3103590-ad6b-4daf-baac-9c0f277890bf', 'bfb6c1df-023f-44a8-8fec-8dcf58c5ce2f', 'Universal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('12883e6a-75aa-495b-a8a1-75f9b5af637d', 'bfb6c1df-023f-44a8-8fec-8dcf58c5ce2f', 'Zoom', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e755f9c9-19e0-4d72-8188-48f6b7106eba', 'bfb6c1df-023f-44a8-8fec-8dcf58c5ce2f', 'SpaceX', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b7c94a67-aa33-4751-9e43-eb4794abc65f', 'bfb6c1df-023f-44a8-8fec-8dcf58c5ce2f', 'DC Comics', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('50db7eb8-fcda-4c16-9b17-064d80f9786f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/adobe.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fe45c14c-7eac-4fb2-bafb-0b3bc4b760da', '50db7eb8-fcda-4c16-9b17-064d80f9786f', 'USPS', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('629c6153-4543-44d3-8d04-be0dba848bd6', '50db7eb8-fcda-4c16-9b17-064d80f9786f', 'Square', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cc34590c-e5ed-47f5-b7aa-8480e04bd0ff', '50db7eb8-fcda-4c16-9b17-064d80f9786f', 'SpaceX', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('162bdc4d-9827-4631-8823-e998534ac356', '50db7eb8-fcda-4c16-9b17-064d80f9786f', 'Adobe', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('63aee6c4-7ed7-41b8-b016-636ddd660513', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/salesforce.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('86252dce-8a34-46b9-be97-cad4e125262a', '63aee6c4-7ed7-41b8-b016-636ddd660513', 'Ebay', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('23aeb1d7-5e09-458c-813c-d5f23595fbf5', '63aee6c4-7ed7-41b8-b016-636ddd660513', 'EA (Electronic Arts)', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dfb78d34-bb54-4da4-a61b-11e520a48f9c', '63aee6c4-7ed7-41b8-b016-636ddd660513', 'Salesforce', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a081a870-13e1-44f4-87b5-4630817944eb', '63aee6c4-7ed7-41b8-b016-636ddd660513', 'Macy''s', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('055db849-c456-487d-8d6f-f0e2dbdc2a77', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/oracle.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4455aa8e-402d-4b88-9d68-aae45565171d', '055db849-c456-487d-8d6f-f0e2dbdc2a77', 'Oracle', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('010f6170-3df0-4364-a949-be877aa2036f', '055db849-c456-487d-8d6f-f0e2dbdc2a77', 'Pizza Hut', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2cba2974-5011-464a-8b37-906d4885d83a', '055db849-c456-487d-8d6f-f0e2dbdc2a77', 'Nvidia', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('50421af8-55e1-4970-86a9-452b5b315ffd', '055db849-c456-487d-8d6f-f0e2dbdc2a77', 'Acer', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('c25b2719-53c8-415e-bc40-fc6e99b394bb', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ibm.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('14d9e096-2fe5-48ca-98f4-efd0edda2565', 'c25b2719-53c8-415e-bc40-fc6e99b394bb', 'IBM', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7e09ca87-8b65-411e-bcfc-edb098f423fb', 'c25b2719-53c8-415e-bc40-fc6e99b394bb', 'Zara', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3599aa52-c981-4191-baea-72d518513ff2', 'c25b2719-53c8-415e-bc40-fc6e99b394bb', 'LG', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('589cfd8e-9b65-438a-8449-18c03da05792', 'c25b2719-53c8-415e-bc40-fc6e99b394bb', 'Ford', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('e9619f4f-7826-4ce2-8ab6-22181f6a7f2c', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/intel.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a8756286-5714-4abc-ad4c-c8c6a53d3812', 'e9619f4f-7826-4ce2-8ab6-22181f6a7f2c', 'Canva', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3ae524f2-d0dd-4f12-8204-4745b914aa3d', 'e9619f4f-7826-4ce2-8ab6-22181f6a7f2c', 'Sony', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('71c40a61-154d-481b-beb2-d19f364057bb', 'e9619f4f-7826-4ce2-8ab6-22181f6a7f2c', 'Target', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1093ca06-7bb1-4f96-81f0-50b016ecea89', 'e9619f4f-7826-4ce2-8ab6-22181f6a7f2c', 'Intel', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('f9eeaab4-e235-4aa6-ac8c-720b642037d6', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/amd.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d852c7fe-e262-4557-849f-b0b186320543', 'f9eeaab4-e235-4aa6-ac8c-720b642037d6', 'Pinterest', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ddb4aa5e-55e1-46a1-ab85-b6107179b9f1', 'f9eeaab4-e235-4aa6-ac8c-720b642037d6', 'Chick-fil-A', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b043d581-2a9c-4d93-9403-f74bc2551d41', 'f9eeaab4-e235-4aa6-ac8c-720b642037d6', 'YouTube', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e111fa44-11c0-4fd9-9ec7-e531065aa2b6', 'f9eeaab4-e235-4aa6-ac8c-720b642037d6', 'AMD', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('21b8dcd5-f40a-481b-bb75-f36ff8e08473', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/nvidia.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e877dcc1-9164-4db3-be6a-8fbc8ab639f9', '21b8dcd5-f40a-481b-bb75-f36ff8e08473', 'Nvidia', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d4280c13-bc43-4aa0-8ae4-a0e91f2ce206', '21b8dcd5-f40a-481b-bb75-f36ff8e08473', 'Adobe', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e0cb04d1-f845-452c-9bfd-e5f41a3ea114', '21b8dcd5-f40a-481b-bb75-f36ff8e08473', 'Chick-fil-A', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('deb51fc2-1fd0-43d8-a572-788fb97bfa3a', '21b8dcd5-f40a-481b-bb75-f36ff8e08473', 'Ubisoft', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('146e83ba-efba-47c5-82c4-6c7cbc6c71b7', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/samsung.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6cffba8d-5e94-4807-8f29-f4e9daaf4981', '146e83ba-efba-47c5-82c4-6c7cbc6c71b7', 'Slack', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('091d3015-5114-4b87-932a-be8df629dd2c', '146e83ba-efba-47c5-82c4-6c7cbc6c71b7', 'Hermes', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3fad39a7-6acf-45bb-b36d-afafc97d9116', '146e83ba-efba-47c5-82c4-6c7cbc6c71b7', 'Samsung', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cc5305c8-8e29-4080-9eae-a05fce0174c9', '146e83ba-efba-47c5-82c4-6c7cbc6c71b7', 'Asus', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('01ea354c-7c4e-4fe8-be2d-544c45593ab1', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/sony.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9010cae5-3369-4d88-bb98-d206a66c4723', '01ea354c-7c4e-4fe8-be2d-544c45593ab1', 'Sony', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a37ec06e-0bb5-40fb-afe3-eefd7eb5cc5d', '01ea354c-7c4e-4fe8-be2d-544c45593ab1', 'Marvel', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9dbdc9d1-24b4-4306-aa0f-32a44f0d35b9', '01ea354c-7c4e-4fe8-be2d-544c45593ab1', 'Ford', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f5f1368a-bf1b-4ba4-9b1c-fa820ae9e45e', '01ea354c-7c4e-4fe8-be2d-544c45593ab1', 'Uniqlo', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('52bc1925-0149-46fe-97db-e5550a27bd3f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/lg.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b63a7349-f908-4249-905f-d5e8eb57b598', '52bc1925-0149-46fe-97db-e5550a27bd3f', 'Sony', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('89af7d7b-b596-4ae9-9357-1baf13a282e8', '52bc1925-0149-46fe-97db-e5550a27bd3f', 'LG', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1cec3002-9e0f-4628-92cf-0d7e5fc5b649', '52bc1925-0149-46fe-97db-e5550a27bd3f', 'Porsche', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8067a4b4-71f8-4e83-8a4c-9858137e1c42', '52bc1925-0149-46fe-97db-e5550a27bd3f', 'Capital One', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('1d6ea791-ff77-4238-b95b-ed184891be68', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/hp.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5a2b79ba-c36c-45f0-9b7a-12acdc63e95f', '1d6ea791-ff77-4238-b95b-ed184891be68', 'AMD', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3a6047c6-545d-4046-9251-53787cfd23d5', '1d6ea791-ff77-4238-b95b-ed184891be68', 'PayPal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('46c79155-4b9a-45a1-b23c-45fbd88bc906', '1d6ea791-ff77-4238-b95b-ed184891be68', 'HP', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('174aaa7e-226f-412a-a19a-49c12508529d', '1d6ea791-ff77-4238-b95b-ed184891be68', 'Netflix', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('6a206da4-2a3f-48e7-bf58-9ad1313da1e0', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/dell.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a6f1ac45-8b84-495f-9520-bbef57c6a8f1', '6a206da4-2a3f-48e7-bf58-9ad1313da1e0', 'Adobe', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9acd513a-10ea-4f4c-9b54-7a718e3f8ecf', '6a206da4-2a3f-48e7-bf58-9ad1313da1e0', 'Dell', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9e166403-d94f-48ee-92fd-dd0596091d2d', '6a206da4-2a3f-48e7-bf58-9ad1313da1e0', 'Oracle', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6b60424d-830b-45dc-baa0-e2a9e981fe34', '6a206da4-2a3f-48e7-bf58-9ad1313da1e0', 'X (Twitter)', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('ee6b83c3-29e6-43b2-8804-4b220d27f4ad', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/lenovo.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('11be81e1-41bf-45ca-92c9-1a90d3aaa2b4', 'ee6b83c3-29e6-43b2-8804-4b220d27f4ad', 'Lenovo', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e5e6d89f-8ffc-458e-92ef-02ad61ee51ea', 'ee6b83c3-29e6-43b2-8804-4b220d27f4ad', 'Domino''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6ad00ac2-7f47-402f-a94d-e99acba380d1', 'ee6b83c3-29e6-43b2-8804-4b220d27f4ad', 'Dell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ef4d553a-c0fd-429d-8fa6-45f30b5cf6f4', 'ee6b83c3-29e6-43b2-8804-4b220d27f4ad', 'Google', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4f294431-8dcd-4c45-9136-59d6040729b7', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/asus.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b82f3688-b52f-4b1c-9ca3-019a011f41dd', '4f294431-8dcd-4c45-9136-59d6040729b7', 'Stripe', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('21f00ed2-7060-49b5-ab4a-c2521c907f34', '4f294431-8dcd-4c45-9136-59d6040729b7', 'Asus', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('34e537cd-f287-44da-b6bb-230f9c2303b2', '4f294431-8dcd-4c45-9136-59d6040729b7', 'KFC', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1f5cebac-833b-4a34-bcc3-9639977822ff', '4f294431-8dcd-4c45-9136-59d6040729b7', 'Warner Bros', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d8ec1290-9635-4552-9125-baf204a53f82', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/acer.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d5cf0897-a41d-440c-99f9-e6ec33d567f1', 'd8ec1290-9635-4552-9125-baf204a53f82', 'Mastercard', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e6a2a59a-035a-441f-b66b-b5e15a07b08f', 'd8ec1290-9635-4552-9125-baf204a53f82', 'Hulu', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('72c3f00c-a786-46ea-95ce-7174dcc04d2d', 'd8ec1290-9635-4552-9125-baf204a53f82', 'TikTok', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2204293a-60b4-429e-92f1-6a77f790eb04', 'd8ec1290-9635-4552-9125-baf204a53f82', 'Acer', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('fb398265-4ad6-4cab-b0fa-5ae81c5a051d', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/cisco.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('22e53673-b2ee-477c-bcf7-4d780a57d215', 'fb398265-4ad6-4cab-b0fa-5ae81c5a051d', 'Nordstrom', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c49be41d-3c6d-4401-88a4-ce2a4246b0d2', 'fb398265-4ad6-4cab-b0fa-5ae81c5a051d', 'Cisco', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('02f74c28-1da6-4411-9701-e88a412855cc', 'fb398265-4ad6-4cab-b0fa-5ae81c5a051d', 'Jeep', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9d6d6001-a17b-4812-8775-aff452151751', 'fb398265-4ad6-4cab-b0fa-5ae81c5a051d', 'McDonald''s', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('7f3c0a46-2585-4892-ab82-3d36d4d9c8c3', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/airbnb.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3f9124d4-bda7-46b4-a4b7-b86d46af0c77', '7f3c0a46-2585-4892-ab82-3d36d4d9c8c3', 'Microsoft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ab17657a-4f66-4e77-b152-d6783ccf1ac0', '7f3c0a46-2585-4892-ab82-3d36d4d9c8c3', 'Airbnb', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7b79b38e-ae89-4903-829e-9c68d3e4adfd', '7f3c0a46-2585-4892-ab82-3d36d4d9c8c3', 'Ford', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b3da0ffc-83a1-4d5d-a00a-f386ad04aade', '7f3c0a46-2585-4892-ab82-3d36d4d9c8c3', 'NASA', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('cb71defb-265a-4a0c-b678-21b960eb1f3c', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/uber.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cfcf8229-a23d-4cb8-9f44-a47676d3e47c', 'cb71defb-265a-4a0c-b678-21b960eb1f3c', 'Target', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6bbdd96a-d61f-497f-a7a8-714e948e6387', 'cb71defb-265a-4a0c-b678-21b960eb1f3c', 'Nintendo', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('820ed091-1bfc-4746-ac9e-80a8eef77408', 'cb71defb-265a-4a0c-b678-21b960eb1f3c', 'Dell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('651065af-ada7-4ad4-a4be-189929b6d857', 'cb71defb-265a-4a0c-b678-21b960eb1f3c', 'Uber', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('44f43946-aed1-4f4f-b015-c7e7ac3df8d9', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/lyft.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dababcd6-ab0c-4818-b36f-96015eb1ff3d', '44f43946-aed1-4f4f-b015-c7e7ac3df8d9', 'EA (Electronic Arts)', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b6bbe2cb-5c3f-4c79-b5fa-3cedc8770596', '44f43946-aed1-4f4f-b015-c7e7ac3df8d9', 'Lyft', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1aa5e226-2d3e-496b-af8b-9db222e185af', '44f43946-aed1-4f4f-b015-c7e7ac3df8d9', 'Mastercard', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2db0748e-c87d-409f-8145-596e193ea4d8', '44f43946-aed1-4f4f-b015-c7e7ac3df8d9', 'Target', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('05f2e1c9-0073-4720-9b8e-ac4b4bce6472', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/doordash.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8ea03789-5a98-45dd-824f-f106d493d991', '05f2e1c9-0073-4720-9b8e-ac4b4bce6472', 'Toyota', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e73ee238-9718-431b-9029-1d622082e2a0', '05f2e1c9-0073-4720-9b8e-ac4b4bce6472', 'DoorDash', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('56120393-d4a0-419b-bfe9-277ffe0218dd', '05f2e1c9-0073-4720-9b8e-ac4b4bce6472', 'H&M', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('996fc7c4-81ae-4577-a51e-98dcdc9f29fd', '05f2e1c9-0073-4720-9b8e-ac4b4bce6472', 'Ubisoft', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('dbdf0020-333b-4bed-985b-55ff58f25c01', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/bumble.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('75563237-9296-4a67-b966-3ca5a0aaa2a4', 'dbdf0020-333b-4bed-985b-55ff58f25c01', 'Nvidia', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dc7a19e8-2e35-42d8-bcb7-710b49fa84d0', 'dbdf0020-333b-4bed-985b-55ff58f25c01', 'Dropbox', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4aa90b6c-f88e-45cd-85ed-40e42d394c90', 'dbdf0020-333b-4bed-985b-55ff58f25c01', 'Bumble', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('edfe93d5-1b17-46c6-a6cd-e74158f3a7a3', 'dbdf0020-333b-4bed-985b-55ff58f25c01', 'North Face', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('a384ee19-dab4-4c23-b3dc-1cac9088f721', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/tinder.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1204f387-7683-48a6-a797-d78621fb75b8', 'a384ee19-dab4-4c23-b3dc-1cac9088f721', 'Tinder', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8bda0dc5-650b-432f-8b43-3ba0ef880a84', 'a384ee19-dab4-4c23-b3dc-1cac9088f721', 'Coca-Cola', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6fad2b70-0b4e-4bcc-9e25-1b08b04c7a2a', 'a384ee19-dab4-4c23-b3dc-1cac9088f721', 'Visa', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ff538858-2b85-4ea7-acea-c5a43e1574c7', 'a384ee19-dab4-4c23-b3dc-1cac9088f721', 'HBO', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('a9930dff-d1ec-4833-9556-b54eb48d8dab', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/youtube.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aa368456-2705-4222-ae0d-8a4a74c3e515', 'a9930dff-d1ec-4833-9556-b54eb48d8dab', 'Ford', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0398fb19-f8c3-4113-8263-4638b8a28283', 'a9930dff-d1ec-4833-9556-b54eb48d8dab', 'Taco Bell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('43da11ae-2266-40be-9cd5-adcfcfe8ffdd', 'a9930dff-d1ec-4833-9556-b54eb48d8dab', 'YouTube', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fafe3218-90a6-4164-8a00-9e5fccb24073', 'a9930dff-d1ec-4833-9556-b54eb48d8dab', 'FedEx', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d64a2893-07d8-4ce2-8329-0760769cc7c8', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/whatsapp.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4ce28a4c-f9e9-442e-ba12-294d42af9a20', 'd64a2893-07d8-4ce2-8329-0760769cc7c8', 'WhatsApp', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8fa6c88b-e165-42e8-8771-bfaf463c2a17', 'd64a2893-07d8-4ce2-8329-0760769cc7c8', 'Samsung', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('15564b17-123b-4ea4-b0b9-37269d119ce8', 'd64a2893-07d8-4ce2-8329-0760769cc7c8', 'Red Bull', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5ae08959-6537-43a1-a0ef-797cd262b782', 'd64a2893-07d8-4ce2-8329-0760769cc7c8', 'Tesla', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('ad5667fa-1e59-49d4-81b2-5bdd45534f1f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/telegram.org?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ed206769-135b-446d-bd97-2b35390ea42d', 'ad5667fa-1e59-49d4-81b2-5bdd45534f1f', 'Telegram', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f5ac5f57-ab49-436d-90c4-e776043a535e', 'ad5667fa-1e59-49d4-81b2-5bdd45534f1f', 'Snapchat', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e9c13bf0-c1ef-4a5f-8925-e9a44f72d9d5', 'ad5667fa-1e59-49d4-81b2-5bdd45534f1f', 'X (Twitter)', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('389cc670-4519-4b5f-85b1-37044c1cf63e', 'ad5667fa-1e59-49d4-81b2-5bdd45534f1f', 'Sephora', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('0350f6c8-4637-4e75-9436-9b0cd08990fe', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/notion.so?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9a4b5d3e-e4e4-465b-84f6-1e3cd69aa8c7', '0350f6c8-4637-4e75-9436-9b0cd08990fe', 'Wendy''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('76f238fa-7d75-45a6-9647-f7995b754e87', '0350f6c8-4637-4e75-9436-9b0cd08990fe', 'Sony', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d6cee7a6-97fa-4235-a79b-f68db672cdaa', '0350f6c8-4637-4e75-9436-9b0cd08990fe', 'Honda', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b5de8534-36a1-40f1-a582-17077cee4634', '0350f6c8-4637-4e75-9436-9b0cd08990fe', 'Notion', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('955b4188-756c-4359-87e0-297b0048fecb', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/figma.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ee9d6e25-39c5-4c81-923f-5e0ed79c7f0c', '955b4188-756c-4359-87e0-297b0048fecb', 'USPS', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c69daf9f-fe36-45b5-bf4b-c8f2a20d4bd7', '955b4188-756c-4359-87e0-297b0048fecb', 'Slack', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('608776f2-befb-461b-9a75-f0821072e493', '955b4188-756c-4359-87e0-297b0048fecb', 'Figma', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b7f81747-8f9b-465e-92ca-0d10255e92f7', '955b4188-756c-4359-87e0-297b0048fecb', 'Intel', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('01c82c0f-188e-498a-a974-fde4d9b93dc0', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/canva.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4b83626d-0655-4e63-b175-60a10ab0164f', '01c82c0f-188e-498a-a974-fde4d9b93dc0', 'LinkedIn', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('84c2e876-815d-4f17-9093-43f3c9ff7846', '01c82c0f-188e-498a-a974-fde4d9b93dc0', 'Panera Bread', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a10a44e1-3374-4868-a70c-3f678dddf6a9', '01c82c0f-188e-498a-a974-fde4d9b93dc0', 'Canva', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7d608126-a2e8-4b62-b341-e77ecdca5c59', '01c82c0f-188e-498a-a974-fde4d9b93dc0', 'Audi', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4afde8c7-6c2f-4c2b-aafd-76a03ed679fd', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/shopify.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c12bab33-7755-4c19-8849-57d1b3283bc3', '4afde8c7-6c2f-4c2b-aafd-76a03ed679fd', 'Papa John''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aae78dc7-8bd1-4504-bc5c-31d0977b7095', '4afde8c7-6c2f-4c2b-aafd-76a03ed679fd', 'Nordstrom', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('38cbca4a-fbf0-48bd-bf59-5767946cf51e', '4afde8c7-6c2f-4c2b-aafd-76a03ed679fd', 'Discord', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ef4ecdb7-d163-407d-888a-90037dc87269', '4afde8c7-6c2f-4c2b-aafd-76a03ed679fd', 'Shopify', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('7cb07d22-fc71-4db6-b80e-b6db261b2d06', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/stripe.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fb6ed302-138e-4cee-98e7-3c72f9f81935', '7cb07d22-fc71-4db6-b80e-b6db261b2d06', 'Reebok', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('df1a6531-1341-44db-b824-d38ca9510259', '7cb07d22-fc71-4db6-b80e-b6db261b2d06', 'Stripe', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3b1a5cb7-2ec1-40b9-9e9d-0b1a55d3b5fe', '7cb07d22-fc71-4db6-b80e-b6db261b2d06', 'IBM', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('17b3c891-541c-4177-a3a0-564e5a4194ec', '7cb07d22-fc71-4db6-b80e-b6db261b2d06', 'Domino''s', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('86943dce-20bb-4c7c-a805-318722cbd5d4', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/paypal.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fc1c15be-5d09-441a-95d6-c37a72a9501e', '86943dce-20bb-4c7c-a805-318722cbd5d4', 'PayPal', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c14dc5e9-4cfe-4525-a4c8-bf6213a952ae', '86943dce-20bb-4c7c-a805-318722cbd5d4', 'Starbucks', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1dc5da02-5416-4f51-b04e-ae89b490d0d0', '86943dce-20bb-4c7c-a805-318722cbd5d4', 'Patagonia', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8bcea595-407d-4b7f-9a5c-15c2da869d16', '86943dce-20bb-4c7c-a805-318722cbd5d4', 'Disney', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('e1a8bc3b-a481-438d-b661-4d969b0787a1', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/squareup.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5d10773a-bbbb-434b-baf3-d0c5d8789b0f', 'e1a8bc3b-a481-438d-b661-4d969b0787a1', 'Reddit', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4da981ff-6f1e-443d-811e-f968fb0bae96', 'e1a8bc3b-a481-438d-b661-4d969b0787a1', 'Subway', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4e6b9713-648e-4685-8d14-b76d41d1a86d', 'e1a8bc3b-a481-438d-b661-4d969b0787a1', 'Wells Fargo', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c02f870e-0501-4411-9cab-83098a4af325', 'e1a8bc3b-a481-438d-b661-4d969b0787a1', 'Square', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('ad3b8ba4-39c8-4d60-b86d-3e18ddd58378', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/visa.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('349ee7cb-e9df-4c67-9e7b-975b6379e14d', 'ad3b8ba4-39c8-4d60-b86d-3e18ddd58378', 'Visa', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('07d359d0-18f0-4777-ba2d-8bbe5a9250fd', 'ad3b8ba4-39c8-4d60-b86d-3e18ddd58378', 'Toyota', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7310e497-d8d5-4024-8588-6622fde7ec66', 'ad3b8ba4-39c8-4d60-b86d-3e18ddd58378', 'Ulta', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7818f162-b156-45c9-b178-ef73b80d38a5', 'ad3b8ba4-39c8-4d60-b86d-3e18ddd58378', 'Tinder', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('aff09d8d-0692-4be2-b3dc-de7ee02c04c1', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/mastercard.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('76b0a1b5-b94e-4850-8839-1e3b544a85b1', 'aff09d8d-0692-4be2-b3dc-de7ee02c04c1', 'Bumble', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7be940de-f56e-49c5-a6aa-6cc28d63c993', 'aff09d8d-0692-4be2-b3dc-de7ee02c04c1', 'Mastercard', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2950eb6f-ed10-47db-8434-28ddd14f55d3', 'aff09d8d-0692-4be2-b3dc-de7ee02c04c1', 'Etsy', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('07c8938b-007a-4916-9595-6421b37abaf2', 'aff09d8d-0692-4be2-b3dc-de7ee02c04c1', 'Zillow', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4e65253d-9cc0-4070-814b-29e11e859c47', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/americanexpress.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2a07fe0d-e5e6-4435-8b66-707dec7e1fd9', '4e65253d-9cc0-4070-814b-29e11e859c47', 'American Express', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d45f00aa-ed27-46c6-b361-5cd01181f4bf', '4e65253d-9cc0-4070-814b-29e11e859c47', 'Acer', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('84234589-9c52-46b4-b010-5622a8fa7780', '4e65253d-9cc0-4070-814b-29e11e859c47', 'Hermes', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ddfe6893-4363-4fba-b1f6-aee6eae47d54', '4e65253d-9cc0-4070-814b-29e11e859c47', 'HP', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('2b39fdff-c6eb-4a93-8c0a-488cc885c103', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/chase.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('62e7aa82-f539-4135-8e6d-635d613e1890', '2b39fdff-c6eb-4a93-8c0a-488cc885c103', 'Chase', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('52731344-bcce-49ff-88a8-554a2dd420e5', '2b39fdff-c6eb-4a93-8c0a-488cc885c103', 'Capital One', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e930026a-4b7b-44ce-9f66-0a2c54c6090b', '2b39fdff-c6eb-4a93-8c0a-488cc885c103', 'Netflix', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4d848a79-a308-4ae8-bece-619660a0d40f', '2b39fdff-c6eb-4a93-8c0a-488cc885c103', 'USPS', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('92c73ea0-61da-4b6b-b558-f48473b4ea41', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/bankofamerica.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f50917d5-65a1-4462-bf73-0d3a58a0b9dd', '92c73ea0-61da-4b6b-b558-f48473b4ea41', 'Bank of America', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('44d6f997-cf00-4c41-9553-0d666e898344', '92c73ea0-61da-4b6b-b558-f48473b4ea41', 'IKEA', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5ce1e02f-25cd-47bc-9e6d-15de06f30075', '92c73ea0-61da-4b6b-b558-f48473b4ea41', 'Paramount', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dd4b7f15-2330-471b-93c0-f61050024104', '92c73ea0-61da-4b6b-b558-f48473b4ea41', 'Spotify', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('c1782163-033c-4280-a9c2-f360308b86b1', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/wellsfargo.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('94680103-ab43-4950-bd76-3238b4c06af1', 'c1782163-033c-4280-a9c2-f360308b86b1', 'IBM', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c644beac-a972-4e19-8bef-e8c27348984d', 'c1782163-033c-4280-a9c2-f360308b86b1', 'Visa', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ce660328-7839-4ea8-bb8c-b97a92059067', 'c1782163-033c-4280-a9c2-f360308b86b1', 'Wells Fargo', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('432331d9-ef58-4e59-b6f8-75dcb7bd6c62', 'c1782163-033c-4280-a9c2-f360308b86b1', 'Porsche', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('e28c36e4-de0e-4e89-8ebc-5fddbbc72d4a', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/capitalone.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('edf6add6-8ee5-4ba4-abf2-14efb32eeec9', 'e28c36e4-de0e-4e89-8ebc-5fddbbc72d4a', 'Capital One', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2c3a45ac-4dbb-42c8-95f3-76b4ab5bc947', 'e28c36e4-de0e-4e89-8ebc-5fddbbc72d4a', 'Telegram', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3a58af06-41a3-4d88-8b0b-4a0675bdd375', 'e28c36e4-de0e-4e89-8ebc-5fddbbc72d4a', 'Ulta', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('91fc7756-fb3c-4eef-936f-5f045c506455', 'e28c36e4-de0e-4e89-8ebc-5fddbbc72d4a', 'Microsoft', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d201f46a-52da-4218-9b90-b30f526a5224', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/tesla.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ae0509ac-1c39-4544-97ae-5041e506e8c9', 'd201f46a-52da-4218-9b90-b30f526a5224', 'Tesla', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b6640406-571a-4a7a-b57f-f57f64ae7834', 'd201f46a-52da-4218-9b90-b30f526a5224', 'Lenovo', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('bd5c5f04-3a7d-4838-b35e-f77f7e7b0412', 'd201f46a-52da-4218-9b90-b30f526a5224', 'Stripe', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('220003ec-d680-45a3-a4ec-9017bc7f942b', 'd201f46a-52da-4218-9b90-b30f526a5224', 'PayPal', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('c65d21c0-34a2-4f51-b7ad-3d127327dd69', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ford.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('333e8da2-66a2-4791-bdb5-1c834dfab8bb', 'c65d21c0-34a2-4f51-b7ad-3d127327dd69', 'American Express', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0447d52d-4082-4bf7-89dc-fe6fa1c887e0', 'c65d21c0-34a2-4f51-b7ad-3d127327dd69', 'Adidas', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0e22f66c-dfc3-4724-b307-d33097c2c124', 'c65d21c0-34a2-4f51-b7ad-3d127327dd69', 'Ford', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f9e94b12-0b15-48dc-af0d-7fadffdad395', 'c65d21c0-34a2-4f51-b7ad-3d127327dd69', 'Nike', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('db29addf-31da-4cdc-8f8b-5c31c0f7967a', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/chevrolet.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('29ee07c9-6451-42b2-a7f6-221f2b42540e', 'db29addf-31da-4cdc-8f8b-5c31c0f7967a', 'Wendy''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0951d220-0f25-46d2-bfcb-d92e5a2fba07', 'db29addf-31da-4cdc-8f8b-5c31c0f7967a', 'Levi''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('27b1b547-02d0-4ac0-91a6-b1c627d0516a', 'db29addf-31da-4cdc-8f8b-5c31c0f7967a', 'Chevrolet', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('38b8532a-ba88-493e-b86e-d6571c76d604', 'db29addf-31da-4cdc-8f8b-5c31c0f7967a', 'Bank of America', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('f7d80a40-4fc5-4f8d-8c00-d1876c2ad9dc', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/toyota.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f690d2c6-76d8-482c-96c1-94eff191f38e', 'f7d80a40-4fc5-4f8d-8c00-d1876c2ad9dc', 'Bumble', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a66ff4de-9a00-42e1-abe0-2e26789493c6', 'f7d80a40-4fc5-4f8d-8c00-d1876c2ad9dc', 'Home Depot', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('01b07db4-659d-4937-8816-83e6f920f330', 'f7d80a40-4fc5-4f8d-8c00-d1876c2ad9dc', 'Facebook', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('46af5f96-102a-4a60-bb2a-6d39fac55bec', 'f7d80a40-4fc5-4f8d-8c00-d1876c2ad9dc', 'Toyota', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('91fdb65a-c2c5-4ca5-9cd3-db5866669590', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/honda.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d7cf6763-d6da-4af7-b5da-9f0feb8e5c12', '91fdb65a-c2c5-4ca5-9cd3-db5866669590', 'Epic Games', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b0743778-71f2-4282-8924-e21a187f3e37', '91fdb65a-c2c5-4ca5-9cd3-db5866669590', 'Honda', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5249d276-8c3e-489e-89ff-7d426f85ef88', '91fdb65a-c2c5-4ca5-9cd3-db5866669590', 'Lyft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0863c310-0961-43c8-acec-fa2d0d49590b', '91fdb65a-c2c5-4ca5-9cd3-db5866669590', 'Asus', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('b64f10b8-1702-4ddf-83d0-a015b5090824', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/nissan.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4672a2d1-375f-49cc-9b0f-65e8bbe1ce57', 'b64f10b8-1702-4ddf-83d0-a015b5090824', 'Nissan', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('22a51dba-f0c4-479b-ab4d-e663a019d283', 'b64f10b8-1702-4ddf-83d0-a015b5090824', 'HBO', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a507f0d1-7a82-40ab-bb06-c364908ce64c', 'b64f10b8-1702-4ddf-83d0-a015b5090824', 'Airbus', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('203cfd9e-5257-4a50-8385-9af08b616053', 'b64f10b8-1702-4ddf-83d0-a015b5090824', 'Hulu', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4550ca75-deb5-464f-88c5-730b1f308102', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/subaru.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c6c37156-356f-407f-b6c6-3dc57e7b542c', '4550ca75-deb5-464f-88c5-730b1f308102', 'Subaru', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('db9dbb64-7c79-4e7c-9675-c222de715c87', '4550ca75-deb5-464f-88c5-730b1f308102', 'Nordstrom', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1060a160-d781-4500-87f0-a782cf445cf0', '4550ca75-deb5-464f-88c5-730b1f308102', 'Apple', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8c04c305-c613-4382-9552-7177bab284cb', '4550ca75-deb5-464f-88c5-730b1f308102', 'Reddit', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('1ae57194-8fff-41ba-acf2-6005d98acb1d', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/vw.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6a40f341-a7b0-46c0-973a-b0849e05e356', '1ae57194-8fff-41ba-acf2-6005d98acb1d', 'Nordstrom', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5be08601-f062-4723-b91e-16d6741a3752', '1ae57194-8fff-41ba-acf2-6005d98acb1d', 'Volkswagen', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dee74ef3-1082-4f7d-90f4-81407c75cdaf', '1ae57194-8fff-41ba-acf2-6005d98acb1d', 'Marvel', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0ed4ca4c-b5f9-4d21-9acd-0338e9c56499', '1ae57194-8fff-41ba-acf2-6005d98acb1d', 'Apple', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('40aad279-6afa-4f76-aaa6-9125cd0e2296', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/bmw.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('16ef9564-7dc3-4a22-ab2f-6b024e2550e4', '40aad279-6afa-4f76-aaa6-9125cd0e2296', 'Ubisoft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('129e5300-6a2c-46a5-be09-a1a2d7ccac92', '40aad279-6afa-4f76-aaa6-9125cd0e2296', 'Wendy''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e8068b77-4afb-47c6-9426-207463597e81', '40aad279-6afa-4f76-aaa6-9125cd0e2296', 'Nissan', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('08edaf6f-9e86-4498-b6a6-7c79d9f498f9', '40aad279-6afa-4f76-aaa6-9125cd0e2296', 'BMW', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('b4107abe-8fe7-4178-864d-dae99413f875', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/mercedes-benz.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('00f96dd5-6d10-451e-ad87-6b737dc7ab01', 'b4107abe-8fe7-4178-864d-dae99413f875', 'Zara', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8807b917-5ea4-480c-97b2-a058cacff9ea', 'b4107abe-8fe7-4178-864d-dae99413f875', 'Mercedes-Benz', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3c289da9-71e3-41fe-b19d-d2e3b3338bab', 'b4107abe-8fe7-4178-864d-dae99413f875', 'Dell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d5d59722-8fe2-4156-8f93-2b7611005677', 'b4107abe-8fe7-4178-864d-dae99413f875', 'Under Armour', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d14d23f9-2249-4a82-96e0-1d0e24bc574e', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/audi.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a8e07f51-7933-4770-a495-ced845ed80fc', 'd14d23f9-2249-4a82-96e0-1d0e24bc574e', 'Audi', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cabcce38-f2e7-461e-854a-36e77a90c3eb', 'd14d23f9-2249-4a82-96e0-1d0e24bc574e', 'Nike', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dc1fc4f3-db33-4ee6-a926-1175b90fed9e', 'd14d23f9-2249-4a82-96e0-1d0e24bc574e', 'Lyft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f6a5f289-1e91-4d98-99ce-c8d3cd22ef5d', 'd14d23f9-2249-4a82-96e0-1d0e24bc574e', 'Telegram', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('89b96419-ae86-4499-bf08-bac053df8219', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/porsche.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ba0be3d0-d53b-4096-bcbd-951cb5b286b3', '89b96419-ae86-4499-bf08-bac053df8219', 'Amazon', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4b9ec00f-f627-4715-bdd4-bde6e8302892', '89b96419-ae86-4499-bf08-bac053df8219', 'Tinder', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('26a4edfd-2e5f-4c8e-8826-df908ac09654', '89b96419-ae86-4499-bf08-bac053df8219', 'Papa John''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2355fbc6-0746-4766-a40e-98d3c26b4170', '89b96419-ae86-4499-bf08-bac053df8219', 'Porsche', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4ef8f4c1-34f0-4797-b984-7286f06694b7', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ferrari.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('489070d9-023a-4d0c-9eba-7715cd7c19d0', '4ef8f4c1-34f0-4797-b984-7286f06694b7', 'Microsoft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('77a7b4c9-eda9-44c1-855f-6ab143a122e9', '4ef8f4c1-34f0-4797-b984-7286f06694b7', 'YouTube', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a16bc1c1-ebcc-4ad0-9077-4865dc47549b', '4ef8f4c1-34f0-4797-b984-7286f06694b7', 'Adobe', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aa64e585-6be3-4f72-98a7-6bb54c3bb070', '4ef8f4c1-34f0-4797-b984-7286f06694b7', 'Ferrari', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('8385e253-ef55-406c-b6a9-574825858f45', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/lamborghini.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6b853cd8-7f93-45bb-8d59-18b2a7fa1cc9', '8385e253-ef55-406c-b6a9-574825858f45', 'Square', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('09f97781-4d27-4b12-ac67-b60cf18829f1', '8385e253-ef55-406c-b6a9-574825858f45', 'Adidas', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c8ee2e2d-4200-4226-9419-a397507808b0', '8385e253-ef55-406c-b6a9-574825858f45', 'Lamborghini', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c4c1bdf0-1bd6-43d4-90c0-fe3a6db82d56', '8385e253-ef55-406c-b6a9-574825858f45', 'Lexus', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d14ca4cb-1e9e-4771-ba65-2c76235364b5', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/maserati.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('eb6a4a59-0fd9-4df9-ac78-3317fa8f73e9', 'd14ca4cb-1e9e-4771-ba65-2c76235364b5', 'PayPal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('73ee5b53-0571-40d4-acb2-0a1b1e564163', 'd14ca4cb-1e9e-4771-ba65-2c76235364b5', 'Chase', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a8d705ae-e25e-4cd5-99a8-d15804515b67', 'd14ca4cb-1e9e-4771-ba65-2c76235364b5', 'Maserati', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5c2e09fa-2e0f-499a-a0f9-36554fde7086', 'd14ca4cb-1e9e-4771-ba65-2c76235364b5', 'Subaru', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4d334b31-4882-4d77-9d36-62f5a520e974', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/hyundai.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8f7f03f0-4d0c-4035-ae51-19d2b181d6ee', '4d334b31-4882-4d77-9d36-62f5a520e974', 'WhatsApp', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aaec30e0-723c-4026-96d4-666537f51c58', '4d334b31-4882-4d77-9d36-62f5a520e974', 'Dropbox', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8d12b019-2654-42c5-b6ec-b9b1a613b78e', '4d334b31-4882-4d77-9d36-62f5a520e974', 'Hyundai', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('efd73b97-59ed-4e78-b6f6-b6e99c139b06', '4d334b31-4882-4d77-9d36-62f5a520e974', 'USPS', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('f6c240b9-821b-4eca-9ee1-e4fee1e2316a', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/kia.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('539c1d94-e1cd-471a-a4a8-f15375482495', 'f6c240b9-821b-4eca-9ee1-e4fee1e2316a', 'Samsung', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4beeb7de-0aae-48aa-825e-daf860d0ea39', 'f6c240b9-821b-4eca-9ee1-e4fee1e2316a', 'Spotify', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f15407ca-92e2-4fd7-923b-35337449c0c8', 'f6c240b9-821b-4eca-9ee1-e4fee1e2316a', 'Papa John''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('eeda9935-0d3f-4eae-8a29-bb58f10262ee', 'f6c240b9-821b-4eca-9ee1-e4fee1e2316a', 'Kia', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('ec4d9b99-8a8b-47d2-b8e2-b98374c76580', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/volvo.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('30487985-9799-4971-b19d-b5d1ef94dff9', 'ec4d9b99-8a8b-47d2-b8e2-b98374c76580', 'Volvo', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d39df848-2a6e-4acb-b057-9577101b2eda', 'ec4d9b99-8a8b-47d2-b8e2-b98374c76580', 'Hulu', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7b0afd40-8584-4d28-9228-88dffea7f7d9', 'ec4d9b99-8a8b-47d2-b8e2-b98374c76580', 'Gamestop', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('06ed7dae-2408-4215-a75f-137ac33ba5dd', 'ec4d9b99-8a8b-47d2-b8e2-b98374c76580', 'Paramount', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('52d13de9-7e37-497a-bd4f-87dfd9493855', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/mazda.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2c9ecbde-17a3-49d4-90c3-21b67354b3ee', '52d13de9-7e37-497a-bd4f-87dfd9493855', 'Marvel', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a2a29266-fefc-4795-917d-844967c599c1', '52d13de9-7e37-497a-bd4f-87dfd9493855', 'Adobe', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1bc3d0bc-5d08-483e-a04a-65ba56f3fec8', '52d13de9-7e37-497a-bd4f-87dfd9493855', 'Bank of America', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a0254ae7-d210-414c-b47e-dd5b2a74a21e', '52d13de9-7e37-497a-bd4f-87dfd9493855', 'Mazda', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('2b785ec6-a874-4b3a-8a6b-77b20c25a5ae', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/lexus.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f9bca0e1-d857-40c3-a687-f538582c1fbb', '2b785ec6-a874-4b3a-8a6b-77b20c25a5ae', 'Lexus', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('658d2c29-b614-4e8d-b141-7c9c7756ddbf', '2b785ec6-a874-4b3a-8a6b-77b20c25a5ae', 'Gucci', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d4c17698-050a-4b52-9f01-9af907b18bf3', '2b785ec6-a874-4b3a-8a6b-77b20c25a5ae', 'Sony', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aa674e51-101a-43ce-b507-30c187284269', '2b785ec6-a874-4b3a-8a6b-77b20c25a5ae', 'Adobe', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('a0480d46-6ff9-426d-8941-0eb70495d64e', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/jeep.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4ffa6b39-fcb0-4b60-93fb-615362c0eb8c', 'a0480d46-6ff9-426d-8941-0eb70495d64e', 'Nike', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('979d0b2d-ef8d-4595-858b-a72baa6844b0', 'a0480d46-6ff9-426d-8941-0eb70495d64e', 'Jeep', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fef743bb-e68f-4516-96fc-8979759b7a07', 'a0480d46-6ff9-426d-8941-0eb70495d64e', 'Pinterest', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('77ffd42f-04bb-4425-8e9a-aeaa88af531c', 'a0480d46-6ff9-426d-8941-0eb70495d64e', 'Tesla', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('b07cb1df-098a-469c-97b9-3d7da3684364', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/mcdonalds.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e527d768-ad6e-47ca-8069-a7d73726a4f9', 'b07cb1df-098a-469c-97b9-3d7da3684364', 'Sephora', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('919da430-3c23-44e4-a1b7-631710bb41a5', 'b07cb1df-098a-469c-97b9-3d7da3684364', 'Dropbox', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('efc049f7-a46f-4663-a15d-dfab222bd301', 'b07cb1df-098a-469c-97b9-3d7da3684364', 'McDonald''s', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('20cf02e8-ba5c-4aa2-abd3-362238ab234b', 'b07cb1df-098a-469c-97b9-3d7da3684364', 'Gamestop', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('c72e32a4-077f-4ade-a19d-8080f46b6fa3', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/bk.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('62a2cf90-22c4-49dd-8883-5e85e5fdaa01', 'c72e32a4-077f-4ade-a19d-8080f46b6fa3', 'Burger King', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7591c69f-753e-43cc-bd0f-42682dcc5f72', 'c72e32a4-077f-4ade-a19d-8080f46b6fa3', 'Ford', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7864eb89-73df-4a9c-96e7-33b2f76cc986', 'c72e32a4-077f-4ade-a19d-8080f46b6fa3', 'Reddit', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('63f6adf3-b3d2-4ede-917c-0f5ff66daa90', 'c72e32a4-077f-4ade-a19d-8080f46b6fa3', 'Visa', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('3cfe773d-953c-4032-a8d2-2c3e8aa63d37', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/wendys.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aef8c510-430d-4179-97f5-5afc55530f9a', '3cfe773d-953c-4032-a8d2-2c3e8aa63d37', 'Canva', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('67b777cd-8da1-4e1c-8b70-351306c68b9c', '3cfe773d-953c-4032-a8d2-2c3e8aa63d37', 'Notion', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fc94e36a-4bc3-47ec-8b77-090bb754d1c6', '3cfe773d-953c-4032-a8d2-2c3e8aa63d37', 'Wendy''s', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8025b9a1-8952-41c4-b298-60bb828550ff', '3cfe773d-953c-4032-a8d2-2c3e8aa63d37', 'Wells Fargo', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('651ddbab-f1ca-43b8-bd86-f8b5af286f33', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/tacobell.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b7079675-6f67-4642-979c-e5b7402a4f05', '651ddbab-f1ca-43b8-bd86-f8b5af286f33', 'Netflix', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a3d9ac69-3b75-40cd-9ae0-b6e54fa2e4c5', '651ddbab-f1ca-43b8-bd86-f8b5af286f33', 'LinkedIn', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f2685be8-dd4c-425f-98f4-38ac2238433c', '651ddbab-f1ca-43b8-bd86-f8b5af286f33', 'Google', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a337aa7d-0863-4a4c-ba6e-8d3ac0d9ebb8', '651ddbab-f1ca-43b8-bd86-f8b5af286f33', 'Taco Bell', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('f34bd8cf-bfb7-4178-b1c9-93a1dd79f101', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/kfc.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4dc051d7-f426-4041-a870-2c0cc892c112', 'f34bd8cf-bfb7-4178-b1c9-93a1dd79f101', 'Twitch', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5f5dbb11-0db1-4d8d-b056-0c8fd44b7b40', 'f34bd8cf-bfb7-4178-b1c9-93a1dd79f101', 'KFC', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2a1ea164-585c-4bf6-a2a0-348dd204c9c4', 'f34bd8cf-bfb7-4178-b1c9-93a1dd79f101', 'Papa John''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9e0bbb64-6896-4c1a-a053-37cee19c12e7', 'f34bd8cf-bfb7-4178-b1c9-93a1dd79f101', 'Notion', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('b97ce066-1000-4c35-aac3-407836af4f06', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/subway.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('686caf48-59f0-4891-bf5d-2764b2cdc6c1', 'b97ce066-1000-4c35-aac3-407836af4f06', 'Spotify', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dd1ae435-4e1d-4d13-b9e0-aaa1b250716a', 'b97ce066-1000-4c35-aac3-407836af4f06', 'Maserati', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('907d9504-6c14-440b-a867-291c209105c0', 'b97ce066-1000-4c35-aac3-407836af4f06', 'Nike', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('292489e6-9afa-40ee-92ff-0e090828ab4d', 'b97ce066-1000-4c35-aac3-407836af4f06', 'Subway', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('90b1bf03-2833-43bb-a75a-2f32bd4f914b', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/dominos.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c42d6dd7-e957-4d93-be28-cabed9975733', '90b1bf03-2833-43bb-a75a-2f32bd4f914b', 'Domino''s', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('201755be-f504-4b17-9863-bef8f3a3cc04', '90b1bf03-2833-43bb-a75a-2f32bd4f914b', 'Apple', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('eb24467a-a97f-4fef-845a-ba49ae703bb7', '90b1bf03-2833-43bb-a75a-2f32bd4f914b', 'Burberry', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d68b72d5-6278-461d-b0d4-f6dba1b10737', '90b1bf03-2833-43bb-a75a-2f32bd4f914b', 'YouTube', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('9e84a33c-6517-44c2-8ebd-e44583809dce', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/pizzahut.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c2449838-70f0-490f-939d-3ccbcd632d77', '9e84a33c-6517-44c2-8ebd-e44583809dce', 'Pizza Hut', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c7dab09a-478d-4bdf-88b2-7b4f42a67d48', '9e84a33c-6517-44c2-8ebd-e44583809dce', 'Microsoft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f2fa5fe2-2971-4cf1-826b-717ffeeb7301', '9e84a33c-6517-44c2-8ebd-e44583809dce', 'Blizzard', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5ae31c1f-b5e3-40d8-8878-06388f2567d6', '9e84a33c-6517-44c2-8ebd-e44583809dce', 'Marvel', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('3e2cc1b1-b188-4fd1-b27b-7313e0cb9ad6', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/papajohns.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('71221d8e-4bad-4141-9d21-b66af4011951', '3e2cc1b1-b188-4fd1-b27b-7313e0cb9ad6', 'Papa John''s', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('44229f1e-2134-477c-a34d-360f138fba3c', '3e2cc1b1-b188-4fd1-b27b-7313e0cb9ad6', 'PayPal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('655c4806-5aef-4640-b4dd-bf833dd2d844', '3e2cc1b1-b188-4fd1-b27b-7313e0cb9ad6', 'McDonald''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5b7872b1-cba2-44f0-ac2a-1c6db76b1c13', '3e2cc1b1-b188-4fd1-b27b-7313e0cb9ad6', 'Gamestop', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('263ba755-79f7-4f2f-b9e5-9d0e4455ee94', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/starbucks.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6eebb09b-9e74-4e7a-ae71-ac87271787f2', '263ba755-79f7-4f2f-b9e5-9d0e4455ee94', 'Starbucks', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('87a3a7d8-1012-46a9-99af-098da944b338', '263ba755-79f7-4f2f-b9e5-9d0e4455ee94', 'Kia', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c871e688-7a9f-4202-b45f-97972b09b775', '263ba755-79f7-4f2f-b9e5-9d0e4455ee94', 'Instagram', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b268ff6e-2c33-421e-9282-125bbba9d83c', '263ba755-79f7-4f2f-b9e5-9d0e4455ee94', 'NASA', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('35dfbac4-1584-4e2a-8ac3-0c5ad7899164', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/dunkindonuts.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('28e94c9f-5f9f-42d5-ad44-cd9284e267ac', '35dfbac4-1584-4e2a-8ac3-0c5ad7899164', 'Panera Bread', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('02218647-8457-4a8f-85f5-84ea0aadf78c', '35dfbac4-1584-4e2a-8ac3-0c5ad7899164', 'Dunkin''', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a64b30b4-6c3f-4b3c-ba01-252d34be112c', '35dfbac4-1584-4e2a-8ac3-0c5ad7899164', 'KFC', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ace3ecde-79c1-4ec5-93fb-7a88454826db', '35dfbac4-1584-4e2a-8ac3-0c5ad7899164', 'Bumble', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('e1df3c18-e949-4e6e-b844-aafe0253de3a', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/chick-fil-a.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4203cc3b-c565-4e8f-baad-66279d5d1b45', 'e1df3c18-e949-4e6e-b844-aafe0253de3a', 'Asus', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3a9e39bc-9518-40b6-ac54-4c57d23a5e88', 'e1df3c18-e949-4e6e-b844-aafe0253de3a', 'Chick-fil-A', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d530ec61-a3c9-4ed0-8d1c-2d9c1da1458d', 'e1df3c18-e949-4e6e-b844-aafe0253de3a', 'Gamestop', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('20a0afaf-7a4d-49d6-9abc-4e2b5a898797', 'e1df3c18-e949-4e6e-b844-aafe0253de3a', 'Under Armour', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('fe70c533-ddb8-4763-a812-b8ed807d4b76', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/chipotle.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ca9fddd2-e6c6-4545-932c-f0038a21da2b', 'fe70c533-ddb8-4763-a812-b8ed807d4b76', 'X (Twitter)', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e8eed42f-e291-46b9-839a-34b0717b9842', 'fe70c533-ddb8-4763-a812-b8ed807d4b76', 'Chipotle', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8395df99-59d6-46ac-95e8-52739092cca0', 'fe70c533-ddb8-4763-a812-b8ed807d4b76', 'Chevrolet', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('91eb8dfa-1ae0-4528-aca5-bbb45135ed02', 'fe70c533-ddb8-4763-a812-b8ed807d4b76', 'Nike', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('6d62068c-a131-4c61-ad64-5f82218d1879', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/panerabread.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('82dbe3ca-6e5e-46a5-96c7-d5f94725db2d', '6d62068c-a131-4c61-ad64-5f82218d1879', 'Panera Bread', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c4a09234-8e61-48c5-917d-ee5f8e151002', '6d62068c-a131-4c61-ad64-5f82218d1879', 'McDonald''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7b75f51c-c52f-415d-900a-4947f6829abd', '6d62068c-a131-4c61-ad64-5f82218d1879', 'Dropbox', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('23f6a51f-6615-4f74-b526-2b6ecbfeaa8b', '6d62068c-a131-4c61-ad64-5f82218d1879', 'Mastercard', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('f709d5db-e664-4fde-a08c-f5c2fb332102', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/coca-cola.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f40a2dd7-b14a-4e3e-899f-9d5e39ee492a', 'f709d5db-e664-4fde-a08c-f5c2fb332102', 'Tesla', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('503990df-b3da-40c8-ac1b-d0278de36aae', 'f709d5db-e664-4fde-a08c-f5c2fb332102', 'Prada', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fbb047bc-9f95-42a8-a989-d3393880258a', 'f709d5db-e664-4fde-a08c-f5c2fb332102', 'Coca-Cola', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('43907e7d-f174-4eee-99b7-4738077ced5a', 'f709d5db-e664-4fde-a08c-f5c2fb332102', 'Monster', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('e8aa5c29-b0e6-4484-b386-59128d8f8c3b', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/pepsi.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('284d9012-e901-492d-be9c-3213007af402', 'e8aa5c29-b0e6-4484-b386-59128d8f8c3b', 'Pepsi', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dfa0a635-d261-4ec1-ba8a-296a0beee668', 'e8aa5c29-b0e6-4484-b386-59128d8f8c3b', 'Instagram', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('50ced5a2-2de2-43a0-9018-2c8c38ede88b', 'e8aa5c29-b0e6-4484-b386-59128d8f8c3b', 'Levi''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ca96b12d-7715-4a3c-aab8-ab444f0c3b77', 'e8aa5c29-b0e6-4484-b386-59128d8f8c3b', 'Zara', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4b1e1ea9-29bd-41b1-a494-5394e225a334', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/redbull.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('621bc0af-8e3b-426e-b78f-ba85898f912a', '4b1e1ea9-29bd-41b1-a494-5394e225a334', 'Red Bull', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('85091de3-17c9-42c3-987a-0092a52f1828', '4b1e1ea9-29bd-41b1-a494-5394e225a334', 'Maserati', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('57b88c80-dab2-4e44-aae6-83577cd5a4c1', '4b1e1ea9-29bd-41b1-a494-5394e225a334', 'LinkedIn', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9692c913-40ba-4a02-8394-8632cd5ee6d6', '4b1e1ea9-29bd-41b1-a494-5394e225a334', 'Volkswagen', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('af6b3858-8db3-4897-9440-1c30a1807e62', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/monsterenergy.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('19567034-0b2b-4168-81fd-5aaebe6c9e70', 'af6b3858-8db3-4897-9440-1c30a1807e62', 'Monster', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('70e92f0f-c769-489c-88b4-cc0a9a113202', 'af6b3858-8db3-4897-9440-1c30a1807e62', 'UPS', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e58e0246-7b21-4fb9-be82-83d631c83a34', 'af6b3858-8db3-4897-9440-1c30a1807e62', 'Amazon', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('be810a2f-08c9-49fb-8fee-81f3052e359e', 'af6b3858-8db3-4897-9440-1c30a1807e62', 'Taco Bell', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('dd0dceb6-df55-43c6-a567-598f0a486ac8', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/walmart.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6bf0b1a6-b664-4548-b19a-56785cada1a0', 'dd0dceb6-df55-43c6-a567-598f0a486ac8', 'Nissan', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a3bd7ea9-6c6c-4afc-b53e-7d4f7c80b8c1', 'dd0dceb6-df55-43c6-a567-598f0a486ac8', 'Sephora', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('54b1f1d5-6d79-46e5-9d93-8d0d7753f4b1', 'dd0dceb6-df55-43c6-a567-598f0a486ac8', 'Walmart', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('85948230-a049-4d25-aacf-911ca6d07455', 'dd0dceb6-df55-43c6-a567-598f0a486ac8', 'Slack', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('f61d8982-bd22-4135-8028-f50605126367', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/target.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6ffb3561-b044-43be-b612-934e6ee5b5f0', 'f61d8982-bd22-4135-8028-f50605126367', 'Target', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3cf7482f-beea-48aa-95a6-f1a5a9f9f30c', 'f61d8982-bd22-4135-8028-f50605126367', 'Gucci', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fef3c3cd-74c6-4c66-8bd7-080e643a2b03', 'f61d8982-bd22-4135-8028-f50605126367', 'Reebok', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('352fbdaa-a2dc-405e-a333-0cf2d73cebc1', 'f61d8982-bd22-4135-8028-f50605126367', 'Nike', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('bef21bff-63d6-4960-84e8-619a5134814a', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/costco.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d30a9241-f506-4ae9-a29d-299e75f8f078', 'bef21bff-63d6-4960-84e8-619a5134814a', 'Costco', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('488da8be-2f12-4dfc-ad58-3decb17535c4', 'bef21bff-63d6-4960-84e8-619a5134814a', 'Dell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('61138067-a150-4dc9-806d-54a933a47d8a', 'bef21bff-63d6-4960-84e8-619a5134814a', 'Square', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9f1e3b61-dbd3-4c70-af4d-0d9cef02322f', 'bef21bff-63d6-4960-84e8-619a5134814a', 'HBO', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('7591856d-2f41-47ef-bbfc-d454a1df0f0f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/bestbuy.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a29cd928-d2e5-499f-bd32-6379f8fe2734', '7591856d-2f41-47ef-bbfc-d454a1df0f0f', 'Universal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('48226175-419c-44b0-bc64-441e9724c9a1', '7591856d-2f41-47ef-bbfc-d454a1df0f0f', 'Shopify', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0f374c9b-709d-4b02-b04e-083455628f64', '7591856d-2f41-47ef-bbfc-d454a1df0f0f', 'Mazda', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('85f5b303-c4f9-44a6-8fc3-9ef0c94d6877', '7591856d-2f41-47ef-bbfc-d454a1df0f0f', 'Best Buy', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('58b197f3-858d-4710-85af-2955ad5c5fe3', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/homedepot.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6392840d-26dd-43ba-bd83-bcc7e471a005', '58b197f3-858d-4710-85af-2955ad5c5fe3', 'USPS', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('516033e0-2b2f-4eff-a37c-b059575924ad', '58b197f3-858d-4710-85af-2955ad5c5fe3', 'Home Depot', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aa1e6265-9c7f-48d9-b245-5113d39f4496', '58b197f3-858d-4710-85af-2955ad5c5fe3', 'Under Armour', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('50f10729-9a4c-4520-ad3f-6e9d9fdd705b', '58b197f3-858d-4710-85af-2955ad5c5fe3', 'Intel', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('89ddca41-872f-4038-a31d-81195ab85364', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/lowes.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ff36fcc3-73b5-4c18-a6d2-7b415b5aa07d', '89ddca41-872f-4038-a31d-81195ab85364', 'Lowe''s', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2e88320c-c700-4662-81dc-820616c8c49c', '89ddca41-872f-4038-a31d-81195ab85364', 'AMD', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('580b572c-339a-4eda-993e-be3bacd44d64', '89ddca41-872f-4038-a31d-81195ab85364', 'Canva', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('76738dc0-60df-4590-99f5-d385b3349dc2', '89ddca41-872f-4038-a31d-81195ab85364', 'Taco Bell', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('c0c2ab3a-0909-4c9f-a2cb-0b55b9e0cddb', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ikea.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('95403c9a-4c96-4adc-8924-7a5bc50b7b2a', 'c0c2ab3a-0909-4c9f-a2cb-0b55b9e0cddb', 'Facebook', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a2429dad-8dcd-41c1-a7f5-8dcf12954b71', 'c0c2ab3a-0909-4c9f-a2cb-0b55b9e0cddb', 'IKEA', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e145c4ed-978c-4a54-8b06-2602c95ad032', 'c0c2ab3a-0909-4c9f-a2cb-0b55b9e0cddb', 'Adobe', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('367f33ad-0ba1-4165-9938-e5fe2479a1d8', 'c0c2ab3a-0909-4c9f-a2cb-0b55b9e0cddb', 'Toyota', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('5c87dec3-b587-443f-9d36-3a8b6ac085f3', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/macys.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f8a32bee-defd-4e3b-859b-40e39aa729c1', '5c87dec3-b587-443f-9d36-3a8b6ac085f3', 'Macy''s', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('38fe8d64-cbea-4e83-a0d9-56ad62b4cdce', '5c87dec3-b587-443f-9d36-3a8b6ac085f3', 'Zara', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('329de56d-6a42-430a-b81e-1c7930aed8e4', '5c87dec3-b587-443f-9d36-3a8b6ac085f3', 'Sephora', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f390e4dc-c969-453f-b776-291091020b4c', '5c87dec3-b587-443f-9d36-3a8b6ac085f3', 'Uniqlo', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('5e6b7e09-e59c-4443-b932-4ffd7b9957df', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/nordstrom.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b6b6772d-ae09-4958-aa75-408ad7af1b68', '5e6b7e09-e59c-4443-b932-4ffd7b9957df', 'IBM', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4db37d6b-e98f-44b7-9b62-70ef4e400569', '5e6b7e09-e59c-4443-b932-4ffd7b9957df', 'Cisco', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('142a65e5-6507-4183-a1bb-077c8b8bff25', '5e6b7e09-e59c-4443-b932-4ffd7b9957df', 'Asus', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1ef1a491-22c5-40af-acdf-02864f8e82ba', '5e6b7e09-e59c-4443-b932-4ffd7b9957df', 'Nordstrom', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d5b8bc13-f6c1-49ae-9331-0596783551a1', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/sephora.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('625a796d-a86e-42b3-b413-2fcd74e7222f', 'd5b8bc13-f6c1-49ae-9331-0596783551a1', 'Sephora', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ce7fd137-91cc-4733-b73f-7b0f29473d39', 'd5b8bc13-f6c1-49ae-9331-0596783551a1', 'Intel', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ec22510a-7795-49d5-b875-86ff704205d5', 'd5b8bc13-f6c1-49ae-9331-0596783551a1', 'Canva', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('47a9d943-f9e4-43c6-a1bb-c1095157b69b', 'd5b8bc13-f6c1-49ae-9331-0596783551a1', 'Sony', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('c0c3f574-f264-4e10-88aa-353fc6cd2966', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ulta.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fcd69551-7c92-4bcc-99c1-7943553d8a45', 'c0c3f574-f264-4e10-88aa-353fc6cd2966', 'Jeep', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7ca41a7c-f771-494f-bf99-17f2d88156ce', 'c0c3f574-f264-4e10-88aa-353fc6cd2966', 'Ulta', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('54239350-e919-49ef-8353-00023c67bbc9', 'c0c3f574-f264-4e10-88aa-353fc6cd2966', 'Lamborghini', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7b0488ea-cc8c-40d2-9533-13277f01d339', 'c0c3f574-f264-4e10-88aa-353fc6cd2966', 'FedEx', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('11ce0536-00d4-4a63-b8cc-d7d09e54478f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/gamestop.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ee82a90a-3714-4920-8339-02a7013497a5', '11ce0536-00d4-4a63-b8cc-d7d09e54478f', 'Gamestop', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b7d01710-7d01-4356-af84-25b664adf102', '11ce0536-00d4-4a63-b8cc-d7d09e54478f', 'Converse', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c92c7b24-5c94-4c0b-ab15-3caa7709062e', '11ce0536-00d4-4a63-b8cc-d7d09e54478f', 'Riot Games', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4f37951a-1244-44b3-b65d-5076328d7f9b', '11ce0536-00d4-4a63-b8cc-d7d09e54478f', 'Macy''s', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('05111dba-b212-48cf-bfea-67eeba83c104', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ebay.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('30054ea9-381b-4510-8b5c-134c29eaa2bb', '05111dba-b212-48cf-bfea-67eeba83c104', 'Wendy''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('bec264cc-f829-4bb9-93e4-9cc2bf43758f', '05111dba-b212-48cf-bfea-67eeba83c104', 'Meta', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('71907c48-df30-4fbf-81ce-c0875efec723', '05111dba-b212-48cf-bfea-67eeba83c104', 'Ebay', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4f8cc1f0-65bf-45b2-9c07-81ee90d28812', '05111dba-b212-48cf-bfea-67eeba83c104', 'IKEA', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('da1d3949-421f-46a6-9535-99a2ee1ccdea', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/etsy.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dadea4c0-fecb-417a-bbcb-3f26e1d755d2', 'da1d3949-421f-46a6-9535-99a2ee1ccdea', 'Dell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1ab0f15a-59ba-41a3-9ffa-21c00e03672e', 'da1d3949-421f-46a6-9535-99a2ee1ccdea', 'Square', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('36ca420e-c3ea-4b1e-b1a1-4b00d923ed15', 'da1d3949-421f-46a6-9535-99a2ee1ccdea', 'Hulu', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e14d53a9-00f8-448b-a917-0f6b465eba4c', 'da1d3949-421f-46a6-9535-99a2ee1ccdea', 'Etsy', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('41ff192b-3991-4f06-be04-761c44b67019', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/zillow.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9d0c3f01-35bc-46ad-a893-77f0d3caa1bc', '41ff192b-3991-4f06-be04-761c44b67019', 'Snapchat', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1b8e2a91-4322-43d2-8c46-efb7562a9cc6', '41ff192b-3991-4f06-be04-761c44b67019', 'Samsung', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('119289f7-0bbf-42d8-9d08-7937684738f1', '41ff192b-3991-4f06-be04-761c44b67019', 'Ford', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4030d453-fbcb-4555-b733-54e8b113a9bd', '41ff192b-3991-4f06-be04-761c44b67019', 'Zillow', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('1e2e543e-a6eb-4b9c-bcc0-e4b41bc7387c', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/nike.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('873f5af2-c985-4f43-890b-b51345e0d775', '1e2e543e-a6eb-4b9c-bcc0-e4b41bc7387c', 'Chanel', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7627694b-ace9-4312-8f39-53e7dce60248', '1e2e543e-a6eb-4b9c-bcc0-e4b41bc7387c', 'Maserati', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('06786383-f044-4d32-8766-9092cf132b39', '1e2e543e-a6eb-4b9c-bcc0-e4b41bc7387c', 'Ubisoft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a0131af5-2be4-46f1-9442-adb86e09f56b', '1e2e543e-a6eb-4b9c-bcc0-e4b41bc7387c', 'Nike', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('2290b69b-dc52-4ba1-9dd5-d01b2db15a67', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/adidas.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('93eccd8e-930e-42c1-beb9-9c9ee32aee60', '2290b69b-dc52-4ba1-9dd5-d01b2db15a67', 'Adidas', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('542a7f5d-41d9-48fc-bfe7-3c17a06694d0', '2290b69b-dc52-4ba1-9dd5-d01b2db15a67', 'Reebok', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7d97616a-595c-415b-b55d-241f9d10dee2', '2290b69b-dc52-4ba1-9dd5-d01b2db15a67', 'Macy''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d0abe5ee-8af6-443c-a10d-6059e695c63e', '2290b69b-dc52-4ba1-9dd5-d01b2db15a67', 'Riot Games', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('a00f4394-80a3-4f11-b5aa-60f403bd5e41', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/puma.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0684f495-0cbb-4370-af77-f24cc4e6c4f2', 'a00f4394-80a3-4f11-b5aa-60f403bd5e41', 'Ferrari', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fe391aa8-b611-4b08-8b77-e6089eb4b6bb', 'a00f4394-80a3-4f11-b5aa-60f403bd5e41', 'Subaru', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('be037d46-04ff-4206-8af8-3d1fa44638e8', 'a00f4394-80a3-4f11-b5aa-60f403bd5e41', 'Puma', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dc7dcca5-7ad7-44f1-8a3c-53af098dff32', 'a00f4394-80a3-4f11-b5aa-60f403bd5e41', 'Levi''s', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('41d8b256-9c5c-419c-bc06-3d6e6eb900a8', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/underarmour.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('21ca755a-d6b9-4fc3-a74f-653548091155', '41d8b256-9c5c-419c-bc06-3d6e6eb900a8', 'Under Armour', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('67a878a3-efb6-44c7-a74d-520ea7bf50a8', '41d8b256-9c5c-419c-bc06-3d6e6eb900a8', 'Taco Bell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('13e34b9f-ac1a-4e92-b6b0-1f808fe2d0cb', '41d8b256-9c5c-419c-bc06-3d6e6eb900a8', 'IKEA', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4c14f33d-4b30-4383-b750-3815d5bd2cd7', '41d8b256-9c5c-419c-bc06-3d6e6eb900a8', 'Slack', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('04a5834b-55fd-4e92-9006-b5b52d58a832', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/reebok.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5fa78dbf-11d7-438e-bbe7-da1a83e3e26c', '04a5834b-55fd-4e92-9006-b5b52d58a832', 'Capital One', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dbebfea9-f139-4dc6-be59-5c8f589be9bd', '04a5834b-55fd-4e92-9006-b5b52d58a832', 'Reebok', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1f6404da-05b7-4ab7-9422-5ff02aecd6cd', '04a5834b-55fd-4e92-9006-b5b52d58a832', 'Taco Bell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d78fb402-2a3b-4bf1-b51e-76c7efed790f', '04a5834b-55fd-4e92-9006-b5b52d58a832', 'Slack', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('277608b9-6e18-4ff3-b071-bf0fa57dfb2f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/vans.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cd0a8d4f-f7bb-4054-9cbb-0530b4ec7fd6', '277608b9-6e18-4ff3-b071-bf0fa57dfb2f', 'Costco', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('eddcbb0b-da6f-42d1-b6c3-a98a8a882d41', '277608b9-6e18-4ff3-b071-bf0fa57dfb2f', 'Canva', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f90ddcf7-aec5-4a3d-a87e-3b91fd3bba5d', '277608b9-6e18-4ff3-b071-bf0fa57dfb2f', 'Honda', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('13e4517e-a6e5-488b-b9b1-150adcad5135', '277608b9-6e18-4ff3-b071-bf0fa57dfb2f', 'Vans', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('6bd1a928-4ec6-42bf-a408-c4f385e6b071', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/converse.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('db4f2d87-6457-407b-bfb9-4c548c9efaba', '6bd1a928-4ec6-42bf-a408-c4f385e6b071', 'Converse', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dff41b21-5b98-42b7-b75f-1cc59eb1f52a', '6bd1a928-4ec6-42bf-a408-c4f385e6b071', 'IKEA', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ec94cbb8-d272-433f-9a59-12e3784e990c', '6bd1a928-4ec6-42bf-a408-c4f385e6b071', 'Samsung', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f9702cba-8b85-4f5c-8cfa-e414d8ea7c58', '6bd1a928-4ec6-42bf-a408-c4f385e6b071', 'Boeing', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('87c4cf3f-7557-4145-b918-bfe75316dfb2', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/gucci.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('386a67e3-e571-46fb-ab79-16a2060ea619', '87c4cf3f-7557-4145-b918-bfe75316dfb2', 'KFC', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('308a83eb-ca3d-4651-b851-02d20c9a4e5a', '87c4cf3f-7557-4145-b918-bfe75316dfb2', 'Snapchat', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('609a508d-d5c5-44ee-a2d2-842c0ff1a007', '87c4cf3f-7557-4145-b918-bfe75316dfb2', 'Gucci', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('55a8b03f-0976-4e2c-adc9-70319b18e001', '87c4cf3f-7557-4145-b918-bfe75316dfb2', 'Patagonia', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('ea3428d0-f0c6-41b3-a672-47326f7b9ac2', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/louisvuitton.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1de7b7b3-2aca-452a-b6c0-75350af0c76b', 'ea3428d0-f0c6-41b3-a672-47326f7b9ac2', 'Macy''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ff8de1f7-dc18-4358-939e-9cc3f2f9b1e8', 'ea3428d0-f0c6-41b3-a672-47326f7b9ac2', 'Red Bull', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ff4c7688-a517-48bd-87ca-698c5eb1a0b1', 'ea3428d0-f0c6-41b3-a672-47326f7b9ac2', 'Louis Vuitton', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8fea4254-2eb0-4de9-a025-45ee0db1e7f4', 'ea3428d0-f0c6-41b3-a672-47326f7b9ac2', 'X (Twitter)', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('37a0bff2-96d3-4337-bb27-c32e22c49291', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/prada.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('01c29d5c-4894-43ec-a1d5-fb0bb46922d0', '37a0bff2-96d3-4337-bb27-c32e22c49291', 'Prada', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('10dea31c-8b71-4e06-9217-a90be37d6a40', '37a0bff2-96d3-4337-bb27-c32e22c49291', 'Ulta', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('aa68d1a9-55d6-4ac1-a086-649bc29ca92b', '37a0bff2-96d3-4337-bb27-c32e22c49291', 'NASA', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('17f8b44e-f1bd-49f2-ba48-9a9110b026ba', '37a0bff2-96d3-4337-bb27-c32e22c49291', 'Sephora', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('1581f577-446d-4565-8dcc-b7fa2cec873b', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/chanel.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('13ed24cf-1cda-47cf-ad56-e72dbbe2ad86', '1581f577-446d-4565-8dcc-b7fa2cec873b', 'Chanel', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3577ba68-a0ca-4670-9559-3be4f4b67440', '1581f577-446d-4565-8dcc-b7fa2cec873b', 'Chevrolet', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5084d65d-477b-4103-89b2-9609312672d8', '1581f577-446d-4565-8dcc-b7fa2cec873b', 'Boeing', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2f1d8e7d-6f9e-4e2d-a5c9-9e03e521a966', '1581f577-446d-4565-8dcc-b7fa2cec873b', 'Stripe', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('16a4e4f7-86f2-4fff-9d9b-345dd277345e', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/hermes.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('84ab956d-834f-4793-bfa4-09bdc38c83a8', '16a4e4f7-86f2-4fff-9d9b-345dd277345e', 'FedEx', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8616aac7-6560-4140-bf47-5fc1b1c4313b', '16a4e4f7-86f2-4fff-9d9b-345dd277345e', 'Subway', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('063633d0-29d2-4e16-8578-c0c9c5513034', '16a4e4f7-86f2-4fff-9d9b-345dd277345e', 'Hermes', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6affe57e-e31c-4fdb-96cd-94425e04c7c2', '16a4e4f7-86f2-4fff-9d9b-345dd277345e', 'Etsy', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('6289fdbc-a607-412a-8fc9-8d1647bc5f03', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/burberry.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('61a662d4-f7df-44e3-9c9e-2bdf8bcc3cf1', '6289fdbc-a607-412a-8fc9-8d1647bc5f03', 'PlayStation', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('469bd491-069d-4372-816b-f7040a733882', '6289fdbc-a607-412a-8fc9-8d1647bc5f03', 'Hermes', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dd0e0fc8-4cb4-46bf-96ad-9b2ccedee127', '6289fdbc-a607-412a-8fc9-8d1647bc5f03', 'Burberry', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a5bbdf5a-d3f1-43e3-86dd-67de116fb19c', '6289fdbc-a607-412a-8fc9-8d1647bc5f03', 'Slack', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('7312bdab-fa8a-43cd-b15a-662cd0b8471f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/zara.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8d5c0623-6d94-45fb-9fac-54ee2f38daf2', '7312bdab-fa8a-43cd-b15a-662cd0b8471f', 'Discord', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c85b7bdc-369e-41ed-b405-ce183f9c6499', '7312bdab-fa8a-43cd-b15a-662cd0b8471f', 'Notion', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('802b304f-3476-4287-be11-73b50252de4e', '7312bdab-fa8a-43cd-b15a-662cd0b8471f', 'Zara', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('bd389276-32b1-43aa-a918-61a3aa695108', '7312bdab-fa8a-43cd-b15a-662cd0b8471f', 'Best Buy', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('bc97669b-f350-4a29-b1d5-5d412067ff37', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/hm.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('38467253-8075-44c1-a166-e08952d8a14b', 'bc97669b-f350-4a29-b1d5-5d412067ff37', 'H&M', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9b0b3ecf-ab98-4be5-af53-1ae3c260e37a', 'bc97669b-f350-4a29-b1d5-5d412067ff37', 'Warner Bros', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('18844b06-a93e-4384-8624-cc0d16e7cbf7', 'bc97669b-f350-4a29-b1d5-5d412067ff37', 'Chick-fil-A', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8543dd4b-87a0-4b61-9e62-50b3e8bd802f', 'bc97669b-f350-4a29-b1d5-5d412067ff37', 'Prada', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('ff1f9019-ae35-40e4-bc26-a24257452dbe', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/uniqlo.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1f97132f-8d19-4ab2-94f1-db6369e005f4', 'ff1f9019-ae35-40e4-bc26-a24257452dbe', 'Lenovo', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('21b3194f-6761-4f9e-aaaa-e6447c492ce6', 'ff1f9019-ae35-40e4-bc26-a24257452dbe', 'Twitch', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f05a2f39-d010-418d-a2d3-4b24a6a9bd93', 'ff1f9019-ae35-40e4-bc26-a24257452dbe', 'Uniqlo', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a53730b1-4e59-4e19-89df-f02c397ef271', 'ff1f9019-ae35-40e4-bc26-a24257452dbe', 'X (Twitter)', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d614ed8f-ef04-4d3d-8bf7-bebb45a748f5', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/gap.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('333a19bd-2eb3-4381-ae30-c1de91cf9325', 'd614ed8f-ef04-4d3d-8bf7-bebb45a748f5', 'Gap', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b0635ba3-a153-41d4-8a36-bed3289b404f', 'd614ed8f-ef04-4d3d-8bf7-bebb45a748f5', 'Pinterest', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('02df7dd3-fdc6-49d0-b757-50b0fe48ab49', 'd614ed8f-ef04-4d3d-8bf7-bebb45a748f5', 'Lexus', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fffffa22-65cd-4be6-9495-ee3ea601d78e', 'd614ed8f-ef04-4d3d-8bf7-bebb45a748f5', 'Tinder', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('45bd8298-6bbb-4c85-bc9d-cf998a16d6eb', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/levi.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('37cebe5e-191a-48bf-b8d2-adf1aedc35d4', '45bd8298-6bbb-4c85-bc9d-cf998a16d6eb', 'Maserati', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('531802d0-ce72-4b75-9a29-4626414aa553', '45bd8298-6bbb-4c85-bc9d-cf998a16d6eb', 'Figma', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('92d0b3c6-7265-4f64-aca6-26c168b75bf3', '45bd8298-6bbb-4c85-bc9d-cf998a16d6eb', 'Canva', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a18027d5-fd7b-48d0-8e14-27a8f4b855bc', '45bd8298-6bbb-4c85-bc9d-cf998a16d6eb', 'Levi''s', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('01f933f8-8dc7-42c4-8b1b-d544ab31a3d0', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/thenorthface.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3ba9a2c5-0607-4f39-99b7-27ff3ed0fcf7', '01f933f8-8dc7-42c4-8b1b-d544ab31a3d0', 'Twitch', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('383617d1-e4a1-4c2a-adfa-4d7a0dfec68e', '01f933f8-8dc7-42c4-8b1b-d544ab31a3d0', 'Levi''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d87dbcb0-e1c3-4313-a186-eceb4ecf02c7', '01f933f8-8dc7-42c4-8b1b-d544ab31a3d0', 'North Face', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0575b3fb-0d0d-4cae-86a0-f87e41da8e26', '01f933f8-8dc7-42c4-8b1b-d544ab31a3d0', 'Warner Bros', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('3d29b374-a92f-40f1-bfc3-67472a0cf35d', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/patagonia.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8f559364-2284-473f-8a1e-c49218ec39b1', '3d29b374-a92f-40f1-bfc3-67472a0cf35d', 'Discord', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('bf76706e-8b19-4de1-9ab7-d932cfe25bdc', '3d29b374-a92f-40f1-bfc3-67472a0cf35d', 'Chase', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9623eb5e-7390-4620-8138-f24fb17431eb', '3d29b374-a92f-40f1-bfc3-67472a0cf35d', 'Patagonia', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('42550f2b-7570-441e-9464-124e8f287064', '3d29b374-a92f-40f1-bfc3-67472a0cf35d', 'UPS', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('6ce84174-54b3-4a1f-9175-b2675c93b2df', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/disney.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a8796250-cc6a-4224-a2e4-dd761329df60', '6ce84174-54b3-4a1f-9175-b2675c93b2df', 'Disney', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7241d035-7482-4905-8b01-23c706f1384a', '6ce84174-54b3-4a1f-9175-b2675c93b2df', 'Jeep', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('078ef65d-efff-4967-a753-13e937a112f7', '6ce84174-54b3-4a1f-9175-b2675c93b2df', 'Chick-fil-A', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('55559f08-4307-4cda-a1a2-c41b94c8f302', '6ce84174-54b3-4a1f-9175-b2675c93b2df', 'North Face', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('3d2f5f77-6101-4071-b00c-8ecd848dac1e', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/warnerbros.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('96ede29f-96ea-4547-a5f1-de99792cbb0c', '3d2f5f77-6101-4071-b00c-8ecd848dac1e', 'Hermes', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1cb4a999-a8dc-4b77-b85f-76fb445bf655', '3d2f5f77-6101-4071-b00c-8ecd848dac1e', 'Burger King', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('44dc5a29-09d5-42c5-8f01-d4ed3a210a5a', '3d2f5f77-6101-4071-b00c-8ecd848dac1e', 'Warner Bros', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f997fd44-f992-41f1-a542-cd84124dfaef', '3d2f5f77-6101-4071-b00c-8ecd848dac1e', 'Meta', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('928b9a13-5790-4fe1-b94a-cc81f9946c69', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/universalpictures.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('85885d76-a7c2-4d5d-8e06-22773a9f6964', '928b9a13-5790-4fe1-b94a-cc81f9946c69', 'American Express', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('7bda847b-d4b0-4789-ae9f-c037140fdc37', '928b9a13-5790-4fe1-b94a-cc81f9946c69', 'Audi', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cfd28d9d-c3da-4fcf-a0b0-97a5285e5e7c', '928b9a13-5790-4fe1-b94a-cc81f9946c69', 'Universal', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6616cbe4-3daa-4506-9169-51b0f03f9df1', '928b9a13-5790-4fe1-b94a-cc81f9946c69', 'Amazon', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4f4fa385-91b2-4aa5-8108-5c31072496a4', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/paramount.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c8d7390c-c8ef-44e5-a072-34b4754e1aa7', '4f4fa385-91b2-4aa5-8108-5c31072496a4', 'PlayStation', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('dbf61ad2-87dc-4bad-af16-3e7e95a21e38', '4f4fa385-91b2-4aa5-8108-5c31072496a4', 'Bank of America', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2f070e4b-c5c3-4fd7-9331-23e42b5aedb0', '4f4fa385-91b2-4aa5-8108-5c31072496a4', 'Paramount', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('df8dd292-f02f-4146-9a7e-184fa405ead6', '4f4fa385-91b2-4aa5-8108-5c31072496a4', 'UPS', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d6b5dd0c-563a-4a55-810a-080fbb1418cb', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/hbo.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('91ec0aba-ba4f-43c0-9208-afee5483b40d', 'd6b5dd0c-563a-4a55-810a-080fbb1418cb', 'Marvel', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5af4bbf5-8f60-42d4-82fe-aef6131487bc', 'd6b5dd0c-563a-4a55-810a-080fbb1418cb', 'HBO', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('066c93d4-6ae6-46c2-8575-9e15ac72e340', 'd6b5dd0c-563a-4a55-810a-080fbb1418cb', 'Discord', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a498077c-142b-4304-8c22-de854a05b2a3', 'd6b5dd0c-563a-4a55-810a-080fbb1418cb', 'Pepsi', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('d0c6bec2-df1f-444e-a15e-a52f10ee0746', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/hulu.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('0a472754-17a3-4092-aada-6a0a5a56acba', 'd0c6bec2-df1f-444e-a15e-a52f10ee0746', 'Hulu', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('fa350bb8-380c-42c8-9c90-67a538fc2b75', 'd0c6bec2-df1f-444e-a15e-a52f10ee0746', 'HBO', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('3f20bd70-78ee-4b33-9f1c-271253bbe14c', 'd0c6bec2-df1f-444e-a15e-a52f10ee0746', 'Jeep', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1224af4c-8c43-4fd7-98ee-ceb77e10523b', 'd0c6bec2-df1f-444e-a15e-a52f10ee0746', 'Porsche', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('8cf919ed-ce65-4d4c-8022-116d37874b7f', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/nintendo.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ffa9080e-09a9-45dc-bd2c-7bf02204bbd4', '8cf919ed-ce65-4d4c-8022-116d37874b7f', 'Marvel', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b3c20b73-313b-4fb2-a898-135c62c78512', '8cf919ed-ce65-4d4c-8022-116d37874b7f', 'YouTube', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('8b316ea8-fbbf-4d39-b998-7c714c29f54a', '8cf919ed-ce65-4d4c-8022-116d37874b7f', 'Nintendo', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f0682479-15c2-4c1a-9282-c846bb7229f4', '8cf919ed-ce65-4d4c-8022-116d37874b7f', 'Salesforce', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('ec109887-a710-4f53-b69e-3c2252ac1ad5', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/playstation.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('58ac6fe7-d383-47af-b8ef-9fbbb703da1f', 'ec109887-a710-4f53-b69e-3c2252ac1ad5', 'PlayStation', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d4270ea2-bd5a-493b-9e6d-a4f70563b0c0', 'ec109887-a710-4f53-b69e-3c2252ac1ad5', 'Boeing', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d770b45c-1923-4370-9e73-08dcc3d42ae1', 'ec109887-a710-4f53-b69e-3c2252ac1ad5', 'McDonald''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d8f3ed36-41c0-4e8f-b547-29f049cb1c3c', 'ec109887-a710-4f53-b69e-3c2252ac1ad5', 'LG', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('df3d0917-7bbc-4ffd-8676-962d82ebda6a', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/xbox.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6b4e9cf0-ced6-4b5f-b078-b4749a0a5604', 'df3d0917-7bbc-4ffd-8676-962d82ebda6a', 'Xbox', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e18da4b7-055a-46f2-888a-d8145c2472bb', 'df3d0917-7bbc-4ffd-8676-962d82ebda6a', 'Oracle', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('42a067d6-25a2-4bd8-be19-4c75cd7023f5', 'df3d0917-7bbc-4ffd-8676-962d82ebda6a', 'Uber', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9175d4ea-a0bb-40b1-bc38-399e68fad9bc', 'df3d0917-7bbc-4ffd-8676-962d82ebda6a', 'Snapchat', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('092a6309-dca9-4729-8665-feadfe95873c', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ea.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d7fe2f59-1747-4b2e-a62f-254e717f86f0', '092a6309-dca9-4729-8665-feadfe95873c', 'EA (Electronic Arts)', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9e732ea9-103b-4903-a8b1-5ce164535081', '092a6309-dca9-4729-8665-feadfe95873c', 'Maserati', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('f70b2be4-38bb-4e77-8a4b-b828fb88710a', '092a6309-dca9-4729-8665-feadfe95873c', 'Dell', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('2a3ca17e-b393-413d-b729-693b2848acb7', '092a6309-dca9-4729-8665-feadfe95873c', 'Honda', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('21621223-e891-4c4b-9643-21f12103980a', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ubisoft.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5e46c377-de5c-4bef-b9e7-cf32a53f84fc', '21621223-e891-4c4b-9643-21f12103980a', 'Ubisoft', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('60b6e342-0309-44db-9705-869c107472d9', '21621223-e891-4c4b-9643-21f12103980a', 'IKEA', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ccc10e1d-ba6c-4b62-ac8e-bf6a734a29d1', '21621223-e891-4c4b-9643-21f12103980a', 'Bumble', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d53d1c98-de7d-4e19-b4fa-9fad3bd83161', '21621223-e891-4c4b-9643-21f12103980a', 'Cisco', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('7a169853-7079-49e4-8a16-6ca31c9834b6', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/epicgames.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('324c4dcd-0538-4bb6-860f-84140375bc95', '7a169853-7079-49e4-8a16-6ca31c9834b6', 'Paramount', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cb25a3f4-0a16-4131-bd0b-720a667398a7', '7a169853-7079-49e4-8a16-6ca31c9834b6', 'Burberry', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5b1bef88-9604-47f3-a495-f647c7ceca8b', '7a169853-7079-49e4-8a16-6ca31c9834b6', 'Bumble', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c694fba8-8ff7-4895-b25f-911ab15a0924', '7a169853-7079-49e4-8a16-6ca31c9834b6', 'Epic Games', true, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('c651227f-a257-48e6-a68f-2736faf99176', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/blizzard.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('71e0a651-778c-4678-9694-b187e1dee4c4', 'c651227f-a257-48e6-a68f-2736faf99176', 'Blizzard', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('831871f8-5da9-4226-b398-619d8601bd82', 'c651227f-a257-48e6-a68f-2736faf99176', 'IKEA', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('75ea5f64-f4ed-4041-9ab5-00df736ba876', 'c651227f-a257-48e6-a68f-2736faf99176', 'Lamborghini', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e6051319-7fcb-4f51-bd2d-bc435d197267', 'c651227f-a257-48e6-a68f-2736faf99176', 'Uber', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('f0d2ae0c-8025-4845-9980-810fa35c4015', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/riotgames.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('09798730-6114-4249-aca8-042082871cbb', 'f0d2ae0c-8025-4845-9980-810fa35c4015', 'Lowe''s', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('058dd4fe-6ec7-4336-9168-5eec8fa341fd', 'f0d2ae0c-8025-4845-9980-810fa35c4015', 'Riot Games', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d17e64f8-4594-4572-bb13-77a4374de370', 'f0d2ae0c-8025-4845-9980-810fa35c4015', 'Etsy', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ab3226f8-8090-4dd3-abf1-480857b6a8c1', 'f0d2ae0c-8025-4845-9980-810fa35c4015', 'Panera Bread', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('3b082fa0-78fb-4a18-b406-9862ca8949c5', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/marvel.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e6d90f34-ae98-46fe-8809-fa6ae5ca0bf8', '3b082fa0-78fb-4a18-b406-9862ca8949c5', 'Marvel', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('70b5ab91-2848-4d25-9932-b6246f0a69c5', '3b082fa0-78fb-4a18-b406-9862ca8949c5', 'Etsy', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('08a13197-7d98-4e2b-a79e-6c5dbc27a55f', '3b082fa0-78fb-4a18-b406-9862ca8949c5', 'Pepsi', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('bab08721-d679-4039-99fe-25da4fff4248', '3b082fa0-78fb-4a18-b406-9862ca8949c5', 'Porsche', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('97f87bcf-0a04-492b-83cb-b431f76d265b', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/dccomics.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9d274b90-d897-4341-9252-a27244750ab9', '97f87bcf-0a04-492b-83cb-b431f76d265b', 'DC Comics', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('832e971e-e40a-47d6-bceb-dc8c370ea731', '97f87bcf-0a04-492b-83cb-b431f76d265b', 'Honda', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c14fa448-fd42-4019-a1a8-d067feb1d26e', '97f87bcf-0a04-492b-83cb-b431f76d265b', 'Canva', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('202640ad-4dd2-4852-a65f-58ccdf95219e', '97f87bcf-0a04-492b-83cb-b431f76d265b', 'Figma', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('558ea0cb-e9dd-4db8-b19e-4b7baa7196d4', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/fedex.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4f0b438f-fc25-4e5b-a7da-02bcf5aafd15', '558ea0cb-e9dd-4db8-b19e-4b7baa7196d4', 'Ulta', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('74fc3401-2761-46d1-b9d3-82790dbb05fe', '558ea0cb-e9dd-4db8-b19e-4b7baa7196d4', 'FedEx', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e16d5503-f857-407c-b965-be58c4123ffd', '558ea0cb-e9dd-4db8-b19e-4b7baa7196d4', 'Adidas', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cd2e5f3b-d04d-47ca-b1c8-5dc2e070ad21', '558ea0cb-e9dd-4db8-b19e-4b7baa7196d4', 'Levi''s', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('4c283505-4447-4d5d-ba18-115a40fd2312', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/ups.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('e069a89e-a3b4-4a61-8110-7d380a1ff52a', '4c283505-4447-4d5d-ba18-115a40fd2312', 'Meta', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1f8c5024-1aff-4860-b0d6-c7adf9381365', '4c283505-4447-4d5d-ba18-115a40fd2312', 'Kia', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('d4ad53f0-1086-48f2-9818-6e28626184d3', '4c283505-4447-4d5d-ba18-115a40fd2312', 'UPS', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('c318acd0-e98d-4655-9635-3202618fd1f2', '4c283505-4447-4d5d-ba18-115a40fd2312', 'Pinterest', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('3807a75c-c485-46d0-ada8-3f28824235ab', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/usps.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b39db23a-b7cf-40b5-b23c-ce571f516d20', '3807a75c-c485-46d0-ada8-3f28824235ab', 'Audi', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('ae8cc14d-26ba-4f05-b8ca-1989eee6523b', '3807a75c-c485-46d0-ada8-3f28824235ab', 'Amazon', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('00aaf2f9-2a76-4b13-b0e5-c56ccda35fc0', '3807a75c-c485-46d0-ada8-3f28824235ab', 'USPS', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('4efc2ee4-5627-4f48-9204-296cb0a68639', '3807a75c-c485-46d0-ada8-3f28824235ab', 'Blizzard', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('daa11a1f-a5da-4bda-b39d-4b94aa0ef619', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/boeing.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('cd34b676-ff29-43fc-ba88-a1a56c16e963', 'daa11a1f-a5da-4bda-b39d-4b94aa0ef619', 'Uniqlo', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('a687442a-99e3-4449-9602-7312ace56bef', 'daa11a1f-a5da-4bda-b39d-4b94aa0ef619', 'Boeing', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('1b75e672-763c-4b54-956d-5e45627c0372', 'daa11a1f-a5da-4bda-b39d-4b94aa0ef619', 'Ubisoft', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('92616273-0804-4571-8f60-fa37d7548a25', 'daa11a1f-a5da-4bda-b39d-4b94aa0ef619', 'Red Bull', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('7775a4a1-7b43-4f90-a5bb-c0495338cb08', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/airbus.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('b41397cb-1a64-440c-8c4b-7fd416cf78cb', '7775a4a1-7b43-4f90-a5bb-c0495338cb08', 'PayPal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('5a25647a-27ae-48f4-a41c-6a3676aad9ff', '7775a4a1-7b43-4f90-a5bb-c0495338cb08', 'Airbus', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('540e4031-eb2d-4897-b48a-2fe675106628', '7775a4a1-7b43-4f90-a5bb-c0495338cb08', 'PlayStation', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6b20c632-bc41-4f71-a848-c760dd5e5707', '7775a4a1-7b43-4f90-a5bb-c0495338cb08', 'Burberry', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('0908460d-fff2-447c-9201-0cb795e1cd75', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/spacex.com?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('59707ac2-9646-48d7-b231-2da73af9e67e', '0908460d-fff2-447c-9201-0cb795e1cd75', 'Universal', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('6c8c7ac8-2534-47b6-9d3c-9c72bf70daf7', '0908460d-fff2-447c-9201-0cb795e1cd75', 'Square', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('da39bff2-41e8-4a98-9fb5-7d35e8c87d46', '0908460d-fff2-447c-9201-0cb795e1cd75', 'SpaceX', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('bc4aed86-b3c9-4d1d-9a20-2aecb7ac37e0', '0908460d-fff2-447c-9201-0cb795e1cd75', 'Volvo', false, 0);


INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('63d87083-726a-4079-b53e-90eeecddedf5', '65d7b3a5-f530-4b71-91f3-ade97a579a70', 'Which brand does this logo belong to?', 'multiple_choice', 'https://logo.clearbit.com/nasa.gov?size=400', 20, 1000, 'Logos', 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('29a16598-2d5e-4b43-ab63-e7d1dd3dd598', '63d87083-726a-4079-b53e-90eeecddedf5', 'Costco', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('9a4fcb61-2e5c-43c7-9b02-ca1abaa29281', '63d87083-726a-4079-b53e-90eeecddedf5', 'Target', false, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('98cb27c4-05ba-4a31-8786-d6cfd38105aa', '63d87083-726a-4079-b53e-90eeecddedf5', 'NASA', true, 0);


INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('199647d3-4cdf-428c-8ffe-6a07a2b9ead2', '63d87083-726a-4079-b53e-90eeecddedf5', 'Adobe', false, 0);
