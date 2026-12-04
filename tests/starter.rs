use app::seeders;
use laravel::testing::prelude::*;

#[laravel::test]
async fn default_seeder_creates_no_demo_accounts(app: Application) {
    app.seed(seeders::database).await;

    app.assert_database_empty("users").await;
}
