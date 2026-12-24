# Command-line demo for ARA 4063 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4063"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4063.summary(lang)
puts Ara4063.privacy_note(lang)
puts
puts "== Ideas =="
Ara4063::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4063.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4063.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4063.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4063::Task.new("venue", true), Ara4063::Task.new("cake")]
guests = [Ara4063::Guest.new("Ana", 1, true), Ara4063::Guest.new("Bob", 1)]
moments = [Ara4063::Moment.new("19:00", "arrival"), Ara4063::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4063.tasks_done(tasks)}/#{tasks.size} (#{Ara4063.progress(Ara4063.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4063.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4063.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4063.budget_share(195.5, guests.size)}"
puts Ara4063.retrospective(moments, lang)
puts Ara4063.welcome("Allyson", lang)
