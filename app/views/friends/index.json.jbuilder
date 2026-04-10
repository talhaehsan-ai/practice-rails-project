json.array! @friends do |friend|
  json.id friend.id
  json.first_name friend.first_name
  json.last_name friend.last_name
  json.phone friend.phone
  json.twitter friend.twitter
  json.email friend.email
end
