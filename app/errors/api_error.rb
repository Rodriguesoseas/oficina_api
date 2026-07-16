class ApiError < StandardError
  attr_reader :code, :details, :status

  def initialize(message, code: "error", status: :unprocessable_entity, details: nil)
    @code = code
    @details = details
    @status = status
    super(message)
  end
end
