# Command-line demo for ARA 4496 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4496"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4496.summary(lang)
puts Ara4496.privacy_note(lang)
puts
puts "== Ideas =="
Ara4496::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4496.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4496.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4496.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4496::Task.new("venue", true), Ara4496::Task.new("cake")]
guests = [Ara4496::Guest.new("Ana", 1, true), Ara4496::Guest.new("Bob", 1)]
moments = [Ara4496::Moment.new("19:00", "arrival"), Ara4496::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4496.tasks_done(tasks)}/#{tasks.size} (#{Ara4496.progress(Ara4496.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4496.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4496.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4496.budget_share(195.5, guests.size)}"
puts Ara4496.retrospective(moments, lang)
puts Ara4496.welcome("Allyson", lang)
