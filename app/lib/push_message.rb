class PushMessage
  def initialize(values)
    @values = values
  end

  def defaults
    {
      user:,
      title: I18n.t(:'common.notification.default_title'),
      sound: "incoming"
    }
  end

  def values
    defaults.merge(@values)
  end

  def user = Rails.configuration.secrets.pushover_user

  def token = Rails.configuration.secrets.pushover_token

  def enabled?(user_key)
    user_key.present? && Rails.env.production?
  end

  def client
    Pushover::Client.new(token: token)
  end

  def notify
    user_key = values[:user]
    Rails.logger.debug { "notify_pushover user: #{user_key} enabled? #{enabled?(user_key)} development? #{Rails.env.development?}" }
    return false unless enabled?(user_key)
    response = client.messages.create(**values)
    return true
  end
end
