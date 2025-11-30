require 'sinatra'
require 'json'
require_relative './life_engine'

# --------------------------------------------------------------
# One global engine
# --------------------------------------------------------------
ENGINE = LifeEngine.new   # starts with a random board (30×50, 30% alive)

# --------------------------------------------------------------
# Routes
# --------------------------------------------------------------

get '/board' do
  json_body(board: ENGINE.as_string, generation: ENGINE.generation_number)
end

post '/step' do
  ENGINE.step
  json_body(board: ENGINE.as_string, generation: ENGINE.generation_number)
end

#    Replace the board with a fresh random one
#    Optional query parameters:
#      ?density=0.25   (default 0.3)
#      ?rows=40
#      ?cols=70
post '/random' do
  density = (params['density'] || 0.3).to_f
  rows    = (params['rows']    || 30).to_i
  cols    = (params['cols']    || 50).to_i
  ENGINE.randomise!(density, rows, cols)
  json_body(board: ENGINE.as_string, generation: ENGINE.generation_number)
end

# --------------------------------------------------------------
# Helpers – make JSON responses a one‑liner
# --------------------------------------------------------------
helpers do
  def json_body(obj)
    content_type :json
    obj.to_json
  end
end
set :public_folder, File.expand_path('public', __dir__)

get '/' do
  send_file File.join(settings.public_folder, 'index.html')
end

error do
  json_body(error: env['sinatra.error'].message)
end
