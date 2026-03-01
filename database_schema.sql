-- ============================================================
--  S A H E L   —   Full Database Schema
--  App: Street Food Delivery (Algeria)
--  Created: 2026-02-28
-- ============================================================

-- ─────────────────────────────────────────────────────────────
-- TABLE: customers
-- Description: Registered customers who place orders
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS customers (
    id              INT             PRIMARY KEY AUTO_INCREMENT,
    nom             VARCHAR(100)    NOT NULL,
    tel             VARCHAR(20)     NOT NULL UNIQUE,   -- required for dialer feature
    email           VARCHAR(150)    NOT NULL UNIQUE,
    password        VARCHAR(255)    NOT NULL,          -- hashed (bcrypt)
    location        VARCHAR(255)    NULL,              -- "lat,lng" string, nullable until GPS setup
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

-- ─────────────────────────────────────────────────────────────
-- TABLE: livreurs (Deliverers)
-- Description: Delivery workers who fulfil orders
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS livreurs (
    id              INT             PRIMARY KEY AUTO_INCREMENT,
    nom             VARCHAR(100)    NOT NULL,
    tel             VARCHAR(20)     NOT NULL UNIQUE,
    email           VARCHAR(150)    NOT NULL UNIQUE,
    password        VARCHAR(255)    NOT NULL,
    location        VARCHAR(255)    NULL,              -- current GPS location "lat,lng"
    is_available    BOOLEAN         DEFAULT TRUE,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

-- ─────────────────────────────────────────────────────────────
-- TABLE: restaurants
-- Description: Street food restaurant / stand listings
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS restaurants (
    id              INT             PRIMARY KEY AUTO_INCREMENT,
    nom             VARCHAR(150)    NOT NULL,
    tel             VARCHAR(20)     NOT NULL,
    email           VARCHAR(150)    NULL,
    adresse         VARCHAR(255)    NOT NULL,
    location        VARCHAR(255)    NULL,              -- "lat,lng"
    image_url       VARCHAR(500)    NULL,
    is_open         BOOLEAN         DEFAULT TRUE,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
);

-- ─────────────────────────────────────────────────────────────
-- TABLE: categories
-- Description: Food categories (Tacos, Mahjouba, Karantika…)
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS categories (
    id              INT             PRIMARY KEY AUTO_INCREMENT,
    nom             VARCHAR(100)    NOT NULL,
    emoji           VARCHAR(10)     NULL,
    image_url       VARCHAR(500)    NULL
);

-- ─────────────────────────────────────────────────────────────
-- TABLE: plats (Dishes / Menu Items)
-- Description: Individual food items offered by restaurants
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS plats (
    id              INT             PRIMARY KEY AUTO_INCREMENT,
    id_restaurant   INT             NOT NULL,
    id_categorie    INT             NOT NULL,
    nom             VARCHAR(150)    NOT NULL,
    description     TEXT            NULL,
    prix            DECIMAL(10, 2)  NOT NULL,
    image_url       VARCHAR(500)    NULL,
    is_available    BOOLEAN         DEFAULT TRUE,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_restaurant)   REFERENCES restaurants(id)  ON DELETE CASCADE,
    FOREIGN KEY (id_categorie)    REFERENCES categories(id)   ON DELETE SET NULL
);

-- ─────────────────────────────────────────────────────────────
-- TABLE: commandes (Orders)
-- Description: Orders placed by customers, fulfilled by livreurs
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS commandes (
    id                      INT             PRIMARY KEY AUTO_INCREMENT,
    id_customer             INT             NOT NULL,
    id_livreur              INT             NULL,       -- assigned after order is accepted
    id_restaurant           INT             NOT NULL,
    status                  ENUM(
                                'pending',      -- waiting for restaurant/livreur
                                'accepted',     -- restaurant accepted
                                'preparing',    -- being prepared
                                'ready',        -- ready for pickup
                                'picked_up',    -- livreur has it
                                'delivered',    -- successfully delivered
                                'cancelled'     -- cancelled by customer or restaurant
                            ) NOT NULL DEFAULT 'pending',
    created_at              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP       DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    -- Denormalized contact/location snapshot (captured at order time)
    tel_customer            VARCHAR(20)     NOT NULL,
    tel_livreur             VARCHAR(20)     NULL,
    tel_restaurant          VARCHAR(20)     NOT NULL,
    location_customer       VARCHAR(255)    NOT NULL,   -- "lat,lng" at time of order
    adresse_restaurant      VARCHAR(255)    NOT NULL,
    prix_commande_totale    DECIMAL(10, 2)  NOT NULL,

    FOREIGN KEY (id_customer)    REFERENCES customers(id)    ON DELETE RESTRICT,
    FOREIGN KEY (id_livreur)     REFERENCES livreurs(id)     ON DELETE SET NULL,
    FOREIGN KEY (id_restaurant)  REFERENCES restaurants(id)  ON DELETE RESTRICT
);

-- ─────────────────────────────────────────────────────────────
-- TABLE: commande_items
-- Description: Individual plats within a single commande
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS commande_items (
    id              INT             PRIMARY KEY AUTO_INCREMENT,
    id_commande     INT             NOT NULL,
    id_plat         INT             NOT NULL,
    quantite        INT             NOT NULL DEFAULT 1,
    prix_unitaire   DECIMAL(10, 2)  NOT NULL,           -- snapshot of price at order time

    FOREIGN KEY (id_commande) REFERENCES commandes(id) ON DELETE CASCADE,
    FOREIGN KEY (id_plat)     REFERENCES plats(id)     ON DELETE RESTRICT
);

-- ─────────────────────────────────────────────────────────────
-- Seed data: Default categories
-- ─────────────────────────────────────────────────────────────
INSERT INTO categories (nom, emoji) VALUES
    ('Tacos',       '🌮'),
    ('Mahjouba',    '🫓'),
    ('Karantika',   '🥘'),
    ('Sandwich',    '🥪'),
    ('Burger',      '🍔'),
    ('Pizza',       '🍕'),
    ('Chawarma',    '🌯'),
    ('Boissons',    '🥤'),
    ('Desserts',    '🍰'),
    ('Divers',      '🍽️');

-- ─────────────────────────────────────────────────────────────
-- Notes
-- ─────────────────────────────────────────────────────────────
-- • location fields store "latitude,longitude" as a VARCHAR for simplicity.
--   Migrate to POINT (spatial type) if using MySQL 5.7.5+ with GIS.
-- • Passwords MUST be hashed server-side (bcrypt / argon2).
-- • Add indexes on foreign key columns for query performance in production.
-- • commande_items.prix_unitaire is a snapshot to protect order history from
--   future price changes on plats.
