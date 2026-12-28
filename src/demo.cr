# Command-line demo for ARA 5769 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5769"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5769.summary(lang)
puts Ara5769.privacy_note(lang)
puts
puts "== Ideas =="
Ara5769::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5769.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5769.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5769.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5769::Task.new("venue", true), Ara5769::Task.new("cake")]
guests = [Ara5769::Guest.new("Ana", 1, true), Ara5769::Guest.new("Bob", 1)]
moments = [Ara5769::Moment.new("19:00", "arrival"), Ara5769::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5769.tasks_done(tasks)}/#{tasks.size} (#{Ara5769.progress(Ara5769.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5769.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5769.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5769.budget_share(195.5, guests.size)}"
puts Ara5769.retrospective(moments, lang)
puts Ara5769.welcome("Allyson", lang)
