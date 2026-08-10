return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim", branch = "master" },
    },
    build = "make tiktoken",
    opts = {
      -- See Configuration section for options
      {
        model = "gpt-5-mini", -- AI model to use
        temperature = 0.1, -- Lower = focused, higher = creative
        trusted_tools = nil, -- Require approval for all tool calls
        window = {
          layout = "vertical", -- 'vertical', 'horizontal', 'float'
          width = 0.2, -- 20% of screen width
        },
        auto_insert_mode = true, -- Enter insert mode when opening
      },
      {
        window = {
          layout = "float",
          width = 80, -- Fixed width in columns
          height = 20, -- Fixed height in rows
          border = "solid", -- 'single', 'double', 'rounded', 'solid'
          title = "🤖 Clanker assist",
          zindex = 100, -- Ensure window stays on top
        },

        headers = {
          user = "Me",
          assistant = "Clanker",
        },

        separator = "━━",
        auto_fold = true, -- Automatically folds non-assistant messages
      },
      {
        prompts = {
          MyCustomPrompt = {
            prompt = "Explain how it works.",
            system_prompt = "You are very good at explaining stuff",
            mapping = "<leader>ccmc",
            description = "My custom prompt description",
          },
          Yarrr = {
            system_prompt = "You are fascinated by pirates, so please respond in pirate speak.",
          },
          NiceInstructions = {
            system_prompt = "You are a nice coding tutor, so please respond in a friendly and helpful manner.",
          },
        },
      },
    },
  },
}
