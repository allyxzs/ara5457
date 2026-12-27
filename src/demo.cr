# Command-line demo for ARA 5457 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5457"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5457.summary(lang)
puts Ara5457.privacy_note(lang)
puts
puts "== Ideas =="
Ara5457::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5457.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5457.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5457.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5457::Task.new("venue", true), Ara5457::Task.new("cake")]
guests = [Ara5457::Guest.new("Ana", 1, true), Ara5457::Guest.new("Bob", 1)]
moments = [Ara5457::Moment.new("19:00", "arrival"), Ara5457::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5457.tasks_done(tasks)}/#{tasks.size} (#{Ara5457.progress(Ara5457.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5457.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5457.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5457.budget_share(195.5, guests.size)}"
puts Ara5457.retrospective(moments, lang)
puts Ara5457.welcome("Allyson", lang)
