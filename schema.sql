-- Schema für US Army Organigram

DROP TABLE IF EXISTS units;

CREATE TABLE units (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    position TEXT,
    parent_id INTEGER,
    FOREIGN KEY(parent_id) REFERENCES units(id)
);

-- Realistischere Major Commands der US Army (vereinfacht) + mehr unterstellte Einheiten
INSERT INTO units (id, name, position, parent_id) VALUES
(1, 'Department of the Army (HQDA)', 'Secretary of the Army / CSA', NULL),
(2, 'US Army Forces Command (FORSCOM)', 'Four‑Star General', 1),
(3, 'US Army Materiel Command (AMC)', 'Four‑Star General', 1),
(4, 'US Army Training and Doctrine Command (TRADOC)', 'Four‑Star General', 1),
(5, 'US Army Cyber Command (ARCYBER)', 'Lt. Gen.', 1),
(6, 'US Army North (USARNORTH)', 'Four‑Star General', 1),
(7, 'US Army South (USARSOUTH)', 'Four‑Star General', 1),
(8, 'US Army Europe & Africa (USAREUR‑AF)', 'Four‑Star General', 1),
(9, 'US Army Pacific (USARPAC)', 'Four‑Star General', 1),
(10, 'US Army Special Operations Command (USASOC)', 'Four‑Star General', 1),
(11, 'US Army Installation Management Command (IMCOM)', 'Lt. Gen.', 1),
(12, 'US Army Medical Command (MEDCOM)', 'Lt. Gen.', 1),
(13, 'U.S. Army Intelligence & Security Command (INSCOM)', 'Lt. Gen.', 1),
(14, 'US Army Acquisition Support Center (USAASC)', 'Lt. Gen.', 1),
(15, 'US Army Test & Evaluation Command (ATEC)', 'Lt. Gen.', 1),
(16, 'AMC → Life‑Cycle Command: CECOM', 'Major General', 3),

-- Beispiel Divisionen unter FORSCOM mit Brigaden und Kompanien
(17, 'I Corps', 'Corps Command', 2),
(18, 'III Corps', 'Corps Command', 2),
(19, 'XVIII Airborne Corps', 'Corps Command', 2),
(20, '1st Infantry Division', 'Division', 17),
(21, '2nd Infantry Division', 'Division', 17),
(22, '3rd Infantry Division', 'Division', 18),
(23, '4th Infantry Division', 'Division', 18),
(24, '82nd Airborne Division', 'Division', 19),
(25, '101st Airborne Division', 'Division', 19),
-- Brigades
(26, '1st Brigade Combat Team', 'BCT', 20),
(27, '2nd Brigade Combat Team', 'BCT', 20),
(28, '3rd Brigade Combat Team', 'BCT', 21),
(29, '4th Brigade Combat Team', 'BCT', 21),
(30, '5th Brigade Combat Team', 'BCT', 22),
(31, '6th Brigade Combat Team', 'BCT', 22),
(32, '7th Brigade Combat Team', 'BCT', 23),
(33, '8th Brigade Combat Team', 'BCT', 23),
(34, '9th Brigade Combat Team', 'BCT', 24),
(35, '10th Brigade Combat Team', 'BCT', 24),
-- Companies
(36, 'A Company', 'Infantry Company', 26),
(37, 'B Company', 'Infantry Company', 26),
(38, 'C Company', 'Infantry Company', 27),
(39, 'D Company', 'Infantry Company', 27),
(40, 'E Company', 'Infantry Company', 28),
(41, 'F Company', 'Infantry Company', 28),
(42, 'G Company', 'Infantry Company', 29),
(43, 'H Company', 'Infantry Company', 29),
(44, 'I Company', 'Infantry Company', 30),
(45, 'K Company', 'Infantry Company', 30),
(46, 'L Company', 'Infantry Company', 31),
(47, 'M Company', 'Infantry Company', 31),
(48, 'N Company', 'Infantry Company', 32),
(49, 'O Company', 'Infantry Company', 32),
(50, 'P Company', 'Infantry Company', 33),
(51, 'Q Company', 'Infantry Company', 33),
(52, 'R Company', 'Infantry Company', 34),
(53, 'S Company', 'Infantry Company', 34),
(54, 'T Company', 'Infantry Company', 35),
(55, 'U Company', 'Infantry Company', 35);