# Command-line demo for ARA 4374 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4374"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4374.summary(lang)
puts Ara4374.privacy_note(lang)
puts
puts "== Ideas =="
Ara4374::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4374.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4374.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4374.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4374::Task.new("venue", true), Ara4374::Task.new("cake")]
guests = [Ara4374::Guest.new("Ana", 1, true), Ara4374::Guest.new("Bob", 1)]
moments = [Ara4374::Moment.new("19:00", "arrival"), Ara4374::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4374.tasks_done(tasks)}/#{tasks.size} (#{Ara4374.progress(Ara4374.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4374.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4374.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4374.budget_share(195.5, guests.size)}"
puts Ara4374.retrospective(moments, lang)
puts Ara4374.welcome("Allyson", lang)
