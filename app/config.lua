local config = require("lapis.config")

config("development", {
  code_cache = "off",
  sqlite = {
    database = "./data/db.sqlite3"
  }
})
