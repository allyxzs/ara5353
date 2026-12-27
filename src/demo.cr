# Command-line demo for ARA 5353 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5353"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5353.summary(lang)
puts Ara5353.privacy_note(lang)
puts
puts "== Ideas =="
Ara5353::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5353.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5353.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5353.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5353::Task.new("venue", true), Ara5353::Task.new("cake")]
guests = [Ara5353::Guest.new("Ana", 1, true), Ara5353::Guest.new("Bob", 1)]
moments = [Ara5353::Moment.new("19:00", "arrival"), Ara5353::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5353.tasks_done(tasks)}/#{tasks.size} (#{Ara5353.progress(Ara5353.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5353.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5353.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5353.budget_share(195.5, guests.size)}"
puts Ara5353.retrospective(moments, lang)
puts Ara5353.welcome("Allyson", lang)
