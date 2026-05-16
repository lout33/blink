INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (1, 'Hospital São Paulo - Hemocentro', -23550000, -46640000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (2, 'Santa Casa de Misericórdia', -23550000, -46630000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (3, 'HemoRio', -22910000, -43200000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (4, 'Hemocentro de Brasília', -15780000, -47930000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (5, 'Hemominas - Belo Horizonte', -19920000, -43930000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (6, 'Hemope - Recife', -8050000, -34900000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (7, 'Hemoce - Fortaleza', -3730000, -38500000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (8, 'Hemoba - Salvador', -12970000, -38500000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (9, 'Hemocentro de Curitiba', -25420000, -49250000);
INSERT INTO DonationCenter (id, name, latitude, longitude) VALUES (10, 'Hemorio - Niterói', -22880000, -43100000);

INSERT INTO DonationQuestion (id, question) VALUES (1, 'Did you have any tattoos or piercings done in the last 12 months?');
INSERT INTO DonationQuestion (id, question) VALUES (2, 'Have you had any major surgery in the last 6 months?');
INSERT INTO DonationQuestion (id, question) VALUES (3, 'Are you currently taking any antibiotics or other medications?');
INSERT INTO DonationQuestion (id, question) VALUES (4, 'Have you traveled to a malaria-endemic area in the last 12 months?');
INSERT INTO DonationQuestion (id, question) VALUES (5, 'Do you weigh at least 50 kg?');
INSERT INTO DonationQuestion (id, question) VALUES (6, 'Have you had any dental procedures in the last 7 days?');
INSERT INTO DonationQuestion (id, question) VALUES (7, 'Have you received any vaccines in the last 30 days?');
INSERT INTO DonationQuestion (id, question) VALUES (8, 'Do you have any chronic diseases such as diabetes, hypertension, or heart conditions?');

INSERT INTO Campaign (id, title, description, location, start_date, end_date, latitude, longitude) VALUES (1, 'Doe Sangue, Salve Vidas', 'Campanha de doação de sangue para o Hospital das Clínicas. Todos os tipos sanguíneos são bem-vindos.', 'Hospital das Clínicas - São Paulo', '2026-06-01', '2026-06-30', -23550000, -46640000);
INSERT INTO Campaign (id, title, description, location, start_date, end_date, latitude, longitude) VALUES (2, 'Dia Mundial do Doador de Sangue', 'Celebração do Dia Mundial do Doador com coleta especial e brindes para doadores.', 'Hemocentro Central', '2026-06-14', '2026-06-14', -22910000, -43200000);
INSERT INTO Campaign (id, title, description, location, start_date, end_date, latitude, longitude) VALUES (3, 'Sangue Jovem - Universitários Solidários', 'Campanha voltada para estudantes universitários. Doe sangue e ganhe certificado de horas complementares.', 'Campus USP - Butantã', '2026-07-01', '2026-07-15', -23560000, -46730000);
INSERT INTO Campaign (id, title, description, location, start_date, end_date, latitude, longitude) VALUES (4, 'Junho Vermelho 2026', 'Mês de conscientização sobre a importância da doação de sangue. Postos de coleta em todo o Brasil.', 'Nacional', '2026-06-01', '2026-06-30', -15780000, -47930000);
INSERT INTO Campaign (id, title, description, location, start_date, end_date, latitude, longitude) VALUES (5, 'Doadores do Amanhã', 'Campanha para novos doadores. Primeira doação com acolhimento especial e orientação.', 'Hemocentro Regional', '2026-08-01', '2026-08-31', -19920000, -43930000);

ALTER SEQUENCE DonationCenter_SEQ RESTART WITH 11;
ALTER SEQUENCE DonationQuestion_SEQ RESTART WITH 9;
ALTER SEQUENCE Campaign_SEQ RESTART WITH 6;
