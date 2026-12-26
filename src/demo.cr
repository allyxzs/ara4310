# Command-line demo for ARA 4310 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4310"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4310.summary(lang)
puts Ara4310.privacy_note(lang)
puts
puts "== Ideas =="
Ara4310::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4310.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4310.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4310.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4310::Task.new("venue", true), Ara4310::Task.new("cake")]
guests = [Ara4310::Guest.new("Ana", 1, true), Ara4310::Guest.new("Bob", 1)]
moments = [Ara4310::Moment.new("19:00", "arrival"), Ara4310::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4310.tasks_done(tasks)}/#{tasks.size} (#{Ara4310.progress(Ara4310.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4310.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4310.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4310.budget_share(195.5, guests.size)}"
puts Ara4310.retrospective(moments, lang)
puts Ara4310.welcome("Allyson", lang)
