# Sessão de ligação da IA para validar telefone de fornecedor.
# RF-07: confirmação por ligação.
# RN-03: conversa deve ter no máximo 45 segundos.
# RNF-02: deve respeitar LGPD (tratamento de dados pessoais).
class CallSession < ApplicationRecord
  belongs_to :supplier

  attr_accessor :id, :supplier, :started_at, :ended_at, :duration,
                :result, :transcript_snippet, :audio_path

  def initialize(id: nil, supplier:, started_at:, ended_at: nil,
                 duration: nil, result: nil, transcript_snippet: nil,
                 audio_path: nil)
    @id = id
    @supplier = supplier
    @started_at = started_at
    @ended_at = ended_at
    @duration = duration
    @result = result
    @transcript_snippet = transcript_snippet
    @audio_path = audio_path
  end

  # RN-03: garante que a duração é de no máximo 45 segundos.
  def validate_duration
    return false unless started_at && ended_at

    self.duration = (ended_at - started_at).to_i
    duration <= 45
  end
end
