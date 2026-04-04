-- Example test file for Diamond Belt lesson 11.13
-- Demonstrates plenary test structure

local utils = require("mini-project.utils")

describe("utils", function()
  describe("capitalize", function()
    it("capitalizes the first letter", function()
      assert.equals("Hello", utils.capitalize("hello"))
    end)

    it("handles empty strings", function()
      assert.equals("", utils.capitalize(""))
    end)

    it("handles single characters", function()
      assert.equals("A", utils.capitalize("a"))
    end)
  end)

  describe("trim", function()
    it("removes leading and trailing whitespace", function()
      assert.equals("hello", utils.trim("  hello  "))
    end)

    it("handles strings with no whitespace", function()
      assert.equals("hello", utils.trim("hello"))
    end)
  end)
end)
