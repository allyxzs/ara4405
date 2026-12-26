# Command-line demo for ARA 4405 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4405"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4405.summary(lang)
puts Ara4405.privacy_note(lang)
puts
puts "== Ideas =="
Ara4405::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4405.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4405.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4405.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4405::Task.new("venue", true), Ara4405::Task.new("cake")]
guests = [Ara4405::Guest.new("Ana", 1, true), Ara4405::Guest.new("Bob", 1)]
moments = [Ara4405::Moment.new("19:00", "arrival"), Ara4405::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4405.tasks_done(tasks)}/#{tasks.size} (#{Ara4405.progress(Ara4405.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4405.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4405.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4405.budget_share(195.5, guests.size)}"
puts Ara4405.retrospective(moments, lang)
puts Ara4405.welcome("Allyson", lang)
