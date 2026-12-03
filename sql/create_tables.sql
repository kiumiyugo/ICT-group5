-- テーブル

CREATE DATABASE IF NOT EXISTS stationery
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;
USE stationery;

DROP TABLE IF EXISTS stationery_inventory;
DROP TABLE IF EXISTS users;

CREATE TABLE stationery_inventory (
  id              VARCHAR(7)   NOT NULL COMMENT '管理番号 ST-0001形式（アプリ側で採番・重複なし）',
  maker_name      VARCHAR(50)  NULL     COMMENT 'メーカー名',
  category        VARCHAR(30)  NOT NULL DEFAULT 'その他'
                  COMMENT '筆記用具/ノート類/ファイル類/その他',
  product_name    VARCHAR(100) NOT NULL COMMENT '製品名（必須）',
  product_code    VARCHAR(50)  NULL     COMMENT '製品番号（品番）',
  price           INT          NOT NULL COMMENT '単価（0以上）',
  stock           INT          NOT NULL COMMENT '在庫数（0以上）',
  alert_threshold INT          NOT NULL DEFAULT 5 COMMENT '在庫不足通知の閾値（追加機能）',
  PRIMARY KEY (id),
  CONSTRAINT chk_inventory_id       CHECK (id REGEXP '^ST-[0-9]{4}$'),
  CONSTRAINT chk_inventory_category CHECK (category IN ('筆記用具','ノート類','ファイル類','その他')),
  CONSTRAINT chk_inventory_price    CHECK (price >= 0),
  CONSTRAINT chk_inventory_stock    CHECK (stock >= 0),
  CONSTRAINT chk_inventory_alert    CHECK (alert_threshold >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='文房具の在庫情報を管理';

-- user_id=学校のメールアドレス（ログインID、メールでの認証はしないで、あくまでIDとして扱う）
CREATE TABLE users (
  user_id       VARCHAR(100) NOT NULL COMMENT 'アカウントID（学校のメールアドレス）重複不可',
  user_name     VARCHAR(50)  NOT NULL COMMENT '氏名（ログイン時にIDと照合）',
  role          VARCHAR(10)  NOT NULL DEFAULT 'user' COMMENT 'admin/user。画面から作成するとuser、adminはDBに直接登録',
  password_hash VARCHAR(255) NOT NULL COMMENT 'パスワードのハッシュ値',
  PRIMARY KEY (user_id),
  CONSTRAINT chk_users_role CHECK (role IN ('admin','user'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='ユーザーの情報を管理';
