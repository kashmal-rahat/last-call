variable "project_id" {
  description = "The GCP project ID"
  type        = string
  default     = "kayrox-last-call"
}

variable "region" {
  description = "The default GCP region"
  type        = string
  default     = "europe-west1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "gemini_flash_model" {
  description = "Gemini Flash model name"
  type        = string
  default     = "gemini-3.8-flash"
}

variable "gemini_live_model" {
  description = "Gemini Live model name"
  type        = string
  default     = "gemini-3.8-live"
}

variable "google_cloud_location" {
  description = "Vertex AI location endpoint for Gemini models"
  type        = string
  default     = "eu"
}

variable "api_min_instances" {
  description = "Minimum instances for the api service (0 to scale to zero, 1 to avoid a cold start on the first page load)"
  type        = number
  default     = 0
}

variable "voice_min_instances" {
  description = "Minimum instances for voice service (0 to scale to zero, 1 to keep a warm instance)"
  type        = number
  default     = 0
}

variable "api_public_url" {
  description = "Public domain / host for api service"
  type        = string
  default     = "api-cujkm3kt5q-ew.a.run.app"
}

variable "voice_public_url" {
  description = "Public domain / host for voice service"
  type        = string
  default     = "voice-cujkm3kt5q-ew.a.run.app"
}

variable "allowed_origins" {
  description = "Allowed CORS and WebSocket origins for production"
  type        = string
  default     = "https://api-cujkm3kt5q-ew.a.run.app,https://voice-cujkm3kt5q-ew.a.run.app"
}

variable "dev_allowed_origins" {
  description = "Additional allowed origins for development"
  type        = string
  default     = "http://localhost:8080,http://localhost:8000"
}




variable "phone_demo_enabled" {
  description = "Phone demo (Module 9, D61): Twilio rings the presenter's own SIM for the demo video. Keep false for the public demo; the phone-demo-config secret needs a version before setting true."
  type        = bool
  default     = false
}

variable "inspector_reading_cache" {
  description = "Inspector reading cache (D45, D63): the same photo returns its stored reading. Set false only to re-test photos; keep true for the public demo."
  type        = bool
  default     = true
}
