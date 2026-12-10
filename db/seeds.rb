# Demo data for SkillSwap. Run with: bin/rails db:seed
puts "Seeding SkillSwap demo data..."

admin = User.find_or_create_by!(email: "centre@skillswap.test") do |u|
  u.name = "Peer Learning Centre"
  u.role = "admin"
  u.password = "password"
end

students = [
  ["Sara Ali", "sara@skillswap.test", "202300001"],
  ["Omar Khalid", "omar@skillswap.test", "202300002"],
  ["Nora Saad", "nora@skillswap.test", "202300003"],
  ["Fahad Nasser", "fahad@skillswap.test", "202300004"],
  ["Reem Hamad", "reem@skillswap.test", "202300005"]
].map do |name, email, sid|
  User.find_or_create_by!(email: email) do |u|
    u.name = name
    u.student_id = sid
    u.password = "password"
  end
end
sara, omar, nora, fahad, reem = students

skills = {
  "Ruby on Rails" => "Programming", "Python" => "Programming", "Data Structures" => "Programming",
  "Calculus I" => "Mathematics", "Discrete Math" => "Mathematics", "Statistics" => "Mathematics",
  "English Writing" => "Languages", "Figma Basics" => "Design", "Physics I" => "Science"
}.to_h { |name, cat| [name, Skill.find_or_create_by!(name: name) { |s| s.category = cat }] }

def offer(user, skill, level, desc, avail)
  Offer.find_or_create_by!(user: user, skill: skill) { |o| o.level = level; o.description = desc; o.availability = avail }
end

o1 = offer(sara, skills["Ruby on Rails"], "Advanced", "MVC, migrations, associations and deploying a small app.", "Sun & Tue after 2pm")
o2 = offer(omar, skills["Calculus I"], "Advanced", "Limits, derivatives and integrals with lots of practice problems.", "Mon & Wed evenings")
offer(nora, skills["English Writing"], "Intermediate", "Help with essays, reports and academic emails.", "Thursday mornings")
o4 = offer(fahad, skills["Data Structures"], "Intermediate", "Linked lists, stacks, queues, trees and Big-O.", "Weekdays 12-2pm")
offer(reem, skills["Figma Basics"], "Intermediate", "Frames, components and simple prototypes for app screens.", "Online, flexible")
offer(sara, skills["Python"], "Intermediate", "Python basics, loops, functions and small scripts.", "Sun after 2pm")

def request_help(user, skill, desc)
  HelpRequest.find_or_create_by!(user: user, skill: skill, description: desc)
end

r1 = request_help(nora, skills["Ruby on Rails"], "I need help building my first CRUD app for SENG 361.")
r2 = request_help(fahad, skills["Calculus I"], "Struggling with integration by parts before the midterm.")
r3 = request_help(reem, skills["Data Structures"], "I don't understand recursion and binary trees.")
request_help(omar, skills["Statistics"], "Need help with hypothesis testing for my lab report.")
request_help(sara, skills["Figma Basics"], "Want to learn how to prototype app screens.")

if Match.none?
  m1 = Match.create!(help_request: r1, offer: o1, matched_by: admin, note: "Meet in the library.")
  m2 = Match.create!(help_request: r2, offer: o2, matched_by: admin)
  m3 = Match.create!(help_request: r3, offer: o4, matched_by: admin)

  m1.tutoring_sessions.create!(scheduled_at: 6.days.ago.change(hour: 14), duration_minutes: 60, location: "Library room 2", status: "completed", rating: 5, feedback: "Very clear, I built my first scaffold!")
  m1.tutoring_sessions.create!(scheduled_at: 2.days.from_now.change(hour: 14), duration_minutes: 90, location: "Library room 2")
  m2.tutoring_sessions.create!(scheduled_at: 3.days.ago.change(hour: 18), duration_minutes: 60, location: "Teams", status: "completed", rating: 4)
  m2.tutoring_sessions.create!(scheduled_at: 1.day.ago.change(hour: 18), duration_minutes: 45, location: "Teams", status: "completed")
  m3.tutoring_sessions.create!(scheduled_at: 3.days.from_now.change(hour: 12), duration_minutes: 60, location: "Building C, room 104")
end

puts "Done. Log in as centre@skillswap.test / password (centre staff) or sara@skillswap.test / password (student)."
