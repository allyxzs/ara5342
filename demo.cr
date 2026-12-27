# Command-line demo for ARA 5342 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5342"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5342.summary(lang)
puts Ara5342.privacy_note(lang)
puts
puts "== Ideas =="
Ara5342::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5342.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5342.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5342.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5342::Task.new("venue", true), Ara5342::Task.new("cake")]
guests = [Ara5342::Guest.new("Ana", 1, true), Ara5342::Guest.new("Bob", 1)]
moments = [Ara5342::Moment.new("19:00", "arrival"), Ara5342::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5342.tasks_done(tasks)}/#{tasks.size} (#{Ara5342.progress(Ara5342.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5342.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5342.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5342.budget_share(195.5, guests.size)}"
puts Ara5342.retrospective(moments, lang)
puts Ara5342.welcome("Allyson", lang)
