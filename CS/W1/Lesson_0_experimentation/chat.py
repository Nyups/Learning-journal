from openai import OpenAI

client = OpenAI()

user_prompt = input("Enter your prompt: ")
system_prompt = "You are a helpful assistant."

response = client.response.create(
    input=user_prompt,
    instructions=system_prompt,
    model="gpt-4.1-mini"
)

print(response.output_text)

#it doesn't work boo