# Command-line demo for ARA 5638 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5638"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5638.summary(lang)
puts Ara5638.privacy_note(lang)
puts
puts "== Ideas =="
Ara5638::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5638.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5638.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5638.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5638::Task.new("venue", true), Ara5638::Task.new("cake")]
guests = [Ara5638::Guest.new("Ana", 1, true), Ara5638::Guest.new("Bob", 1)]
moments = [Ara5638::Moment.new("19:00", "arrival"), Ara5638::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5638.tasks_done(tasks)}/#{tasks.size} (#{Ara5638.progress(Ara5638.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5638.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5638.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5638.budget_share(195.5, guests.size)}"
puts Ara5638.retrospective(moments, lang)
puts Ara5638.welcome("Allyson", lang)
