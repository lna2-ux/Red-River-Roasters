env_file = Rails.root.join(".env")
if File.exist?(env_file)
  File.foreach(env_file) do |line|
    clean = line.strip
    next if clean.empty? || clean.start_with?("#")

    key, val = clean.split("=", 2)
    ENV[key.strip] = val.strip.gsub(/\A['"]|['"]\z/, "") if key.present? && val.present?
  end
end

publishable_key = ENV["STRIPE_PUBLISHABLE_KEY"].to_s.strip.presence ||
                  Rails.application.credentials.dig(:stripe, :publishable_key)

secret_key      = ENV["STRIPE_SECRET_KEY"].to_s.strip.presence ||
                  Rails.application.credentials.dig(:stripe, :secret_key)

Rails.configuration.stripe = {
  publishable_key: publishable_key,
  secret_key: secret_key
}

Stripe.api_key = secret_key
