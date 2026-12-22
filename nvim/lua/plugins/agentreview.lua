return {
	"m-alekseev/agentreview.nvim",
	opts = {
		transport = "herdr",
		show_untracked = false,
		untracked_excludes = {
			".venv/", "venv/", "node_modules/", "dist/", "build/", "target/",
			".cache/", ".env", ".env.*", "*.key", "*.pem",
		},
	},
	cmd = { "AgentReview", "AgentReviewCommit", "AgentReviewComment", "AgentReviewSend", "AgentReviewTarget" },
	keys = {
		{ "<leader>rr", "<cmd>AgentReview<cr>", desc = "Agent review" },
		{ "<leader>rh", "<cmd>AgentReviewCommit<cr>", desc = "Agent review commit" },
		{ "<leader>rt", "<cmd>AgentReviewTarget<cr>", desc = "Agent review target" },
		{ "<leader>rs", "<cmd>AgentReviewSend<cr>", desc = "Agent review send" },
	},
}
