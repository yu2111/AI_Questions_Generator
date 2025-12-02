require 'openai'

class QuestionsController < ApplicationController
  def index
  end

  def generate
    client = OpenAI::Client.new(access_token: ENV['OPENAI_API_KEY'])
    topic = params[:topic]

    response = client.chat(
      parameters: {
        model: "gpt-4",
        messages: [
          { role: "system", content: "You are an expert discussion facilitator." },
          { role: "user", content: "Generate 5 discussion questions about: #{topic}" }
        ],
        temperature: 0.7
      }
    )

    text = response.dig("choices", 0, "message", "content")
    @questions = text.split("\n").reject(&:empty?)

    render :index
  end
end
