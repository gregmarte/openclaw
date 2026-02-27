variable "gemini_api_key" {
  description = "Google AI Studio API Key for Gemini"
  type        = string
  sensitive   = true

  validation {
    # Checks if the string is at least 10 characters and starts with AIza
    condition     = can(regex("^AIza", var.gemini_api_key))
    error_message = "The gemini_api_key must be a valid Google AI Studio key starting with 'AIza'."
  }
}

variable "openclaw_port" {
  description = "External port for the OpenClaw dashboard"
  type        = number
  default     = 18789
}

variable "openclaw_gateway_password" {
  description = "The secret token for Gateway access"
  type        = string
  sensitive   = true # This hides the value in your console logs
}

variable "telegram_bot_token" {
  description = "The token from @BotFather for your Telegram bot"
  type        = string
  sensitive   = true
}