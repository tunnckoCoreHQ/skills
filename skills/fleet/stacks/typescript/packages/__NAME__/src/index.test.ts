import assert from "node:assert/strict";
import { test } from "node:test";

import { name } from "./index.ts";

await test("exports the name of the package", () => {
  assert.equal(name, "__NAME__");
});
