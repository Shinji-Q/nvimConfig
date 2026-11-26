vim.keymap.set('n', '<C-c>', 'I//<Esc>')
vim.keymap.set('n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>')

--[[
--]]
local jdtls = require("jdtls")

-- 1. Find the project root directory
local root_markers = { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" }
local root_dir = require("jdtls.setup").find_root(root_markers)
if root_dir == "" then
  return
end

-- 2. Define a unique workspace folder per project
local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. project_name

-- 3. Point to your Mason jdtls executable

local mason_path = vim.fn.stdpath("data") .. "/mason"
local jdtls_bin = mason_path .. "/bin/jdtls"
local lombok_jar = "/home/shinji/.local/share/nvim/mason/packages/jdtls/lombok.jar"

-- 4. Configure and attach
local config = {
  cmd = {
    jdtls_bin,
    "-data", workspace_dir,
    "--jvm-arg=-javaagent:"..lombok_jar,
  },
  root_dir = root_dir,
  settings = {
    java = {
      -- Configure extra JDKs here if your project doesn't use Java 21
      configuration = {
        runtimes = {
          -- { name = "JavaSE-17", path = "/path/to/jdk-17" },
        },
      },
    },
  },
}

jdtls.start_or_attach(config)
--[[
--]]
