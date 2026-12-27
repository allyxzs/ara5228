# Command-line demo for ARA 5228 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5228"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5228.summary(lang)
puts Ara5228.privacy_note(lang)
puts
puts "== Ideas =="
Ara5228::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5228.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5228.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5228.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5228::Task.new("venue", true), Ara5228::Task.new("cake")]
guests = [Ara5228::Guest.new("Ana", 1, true), Ara5228::Guest.new("Bob", 1)]
moments = [Ara5228::Moment.new("19:00", "arrival"), Ara5228::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5228.tasks_done(tasks)}/#{tasks.size} (#{Ara5228.progress(Ara5228.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5228.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5228.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5228.budget_share(195.5, guests.size)}"
puts Ara5228.retrospective(moments, lang)
puts Ara5228.welcome("Allyson", lang)
