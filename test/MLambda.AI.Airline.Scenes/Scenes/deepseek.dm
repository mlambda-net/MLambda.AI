-- deepseek.dm — the one POST, checked without the network: where it goes, what it carries, and how its answer is read.
dream "deepseek"
library "MLambda.AI.Airline.Scenes.Asked"

scene "it posts to the hard-coded endpoint"
  when  call deepSeek "endpoint"
  then  value says "https://api.deepseek.com/chat/completions"

scene "with the key as a bearer token"
  when  call deepSeek "authorization"
  then  value says "Bearer sk-test-not-a-real-key"

scene "the body asks the chat model"
  when  call deepSeekSent "the system prompt" "the user prompt" "model"
  then  value says "deepseek-chat"

scene "in JSON mode"
  when  call deepSeekSent "the system prompt" "the user prompt" "format"
  then  value says "json_object"

scene "without streaming"
  when  call deepSeekSent "the system prompt" "the user prompt" "stream"
  then  value says "no"

scene "with both prompts, in order"
  when  call deepSeekSent "the system prompt" "the user prompt" "messages"
  then  value says "system: the system prompt; user: the user prompt"

scene "and no key"
  when  call deepSeekSent "the system prompt" "the user prompt" "has the key"
  then  value says "no"

scene "it returns the first choice's content"
  when  call deepSeekAnswers "{'reply': 'hi'}"
  then  value says "{'reply': 'hi'}"

scene "a refusal is unavailable, and says the status"
  when  call deepSeekReads 401 "{'error': 'bad key {key}'}"
  then  value says "unavailable: DeepSeek answered 401."

scene "an empty answer is unavailable"
  when  call deepSeekReads 200 "{'choices': []}"
  then  value says "unavailable: DeepSeek answered with no content."

scene "the key is read from LLM-API first"
  when  call keyRead "LLM-API=a LLM_API=b"
  then  value says "a"

scene "then from LLM_API when the first is blank"
  when  call keyRead "LLM-API=_ LLM_API=b"
  then  value says "b"

scene "and is absent when neither is set"
  when  call keyRead ""
  then  value says "none"

scene "a blank key is no key, so nothing is sent"
  when  call keyRead "LLM-API=_ LLM_API=__"
  then  value says "none"
