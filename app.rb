# Ruby Sinatra fitness app (build variant 3)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-fitness-123"

ITEMS = []

get "/fitnesss" do
  ITEMS.join("\n")
end

post "/fitnesss" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
