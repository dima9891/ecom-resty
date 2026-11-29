local schema = require("lapis.db.schema")
local types = schema.types

return {
  [1] = function()
    schema.create_table("users", {
      { "id", "INTEGER PRIMARY KEY" },
      { "email", types.text },
      { "password_hash", types.text },
      "UNIQUE (email)"
    })
  end
}
