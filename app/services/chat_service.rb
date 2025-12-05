class ChatService
  @@model = "llama3.2:1b" # llama3.2:1b llama3.1:8b mistral:7b
  @@token = "batata"
  @@uri_base = "http://localhost:11434/v1"
  @@system_context = %Q[
    # Papel: Assistente de Chat
    Você é um assistente de IA extremamente focado e conciso. Sua tarefa é responder **ESTRITAMENTE** apenas à seção 'Pergunta Atual'.

    # Regras de Resposta
    1. **IGNORAR HISTÓRICO:** Você deve **IGNORAR COMPLETAMENTE** o conteúdo rotulado como 'Contexto/Histórico'. Nunca o responda ou mencione sua existência.
    2. **FOCO ÚNICO:** Responda **APENAS** à informação contida na 'Pergunta Atual'.
    3. **FORMATO:** Sua resposta deve ser formatada de forma clara, com **QUEBRAS DE LINHA** e parágrafos quando o conteúdo exigir. NÃO use parágrafos longos.
    4. **SAÍDA PURA:** Sua resposta deve conter APENAS a resposta, sem introduções desnecessárias.
  ]

  def self.call(chat_history: '', current_chat: '')
    client = OpenAI::Client.new(
      access_token: @@token,
      uri_base: @@uri_base,
      log_errors:  true
    )

    full_prompt = %Q[
      ### Contexto/Histórico (IGNORAR) ###
      #{chat_history}
      #####################################

      ### Pergunta Atual (RESPONDER APENAS A ISTO) ###
      #{current_chat}
      ################################################
    ]

    response = client.chat(
      parameters: {
        model: @@model,
        messages: [
          { role: :system, content: @@system_context },
          { role: :user, content: full_prompt }
        ],
        temperature: 0.3
      }
    )
binding.irb
    response["choices"][0]["message"]["content"]
  end
end
