# Command-line demo for ARA 5575 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5575"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5575.summary(lang)
puts Ara5575.privacy_note(lang)
puts
puts "== Ideas =="
Ara5575::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5575.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5575.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5575.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5575::Task.new("venue", true), Ara5575::Task.new("cake")]
guests = [Ara5575::Guest.new("Ana", 1, true), Ara5575::Guest.new("Bob", 1)]
moments = [Ara5575::Moment.new("19:00", "arrival"), Ara5575::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5575.tasks_done(tasks)}/#{tasks.size} (#{Ara5575.progress(Ara5575.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5575.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5575.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5575.budget_share(195.5, guests.size)}"
puts Ara5575.retrospective(moments, lang)
puts Ara5575.welcome("Allyson", lang)
