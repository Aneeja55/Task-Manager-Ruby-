class TaskManager
  def initialize
    @tasks = []
  end

  def add_task
    print "Enter the task: "
    task = gets.chomp
    @tasks << task
    puts "Task added!"
  end

  def show_tasks
    if @tasks.length == 0
      puts "No tasks found."
    else
      puts "\nTasks:"
      i = 0

      while i < @tasks.length
        puts "#{i + 1}. #{@tasks[i]}"
        i += 1
      end
    end
  end

  def remove_task
    show_tasks

    if @tasks.length > 0
      print "Enter task number to remove: "
      num = gets.chomp.to_i

      if num > 0 && num <= @tasks.length
        removed_task = @tasks.delete_at(num - 1)
        puts "#{removed_task} removed successfully."
      else
        puts "Invalid task number."
      end
    end
  end
end

task_manager = TaskManager.new

loop do
  puts "\n--- Simple Task Manager ---"
  puts "1. Add Task"
  puts "2. View Tasks"
  puts "3. Remove Task"
  puts "4. Exit"

  print "Choose an option: "
  choice = gets.chomp.to_i

  if choice == 1
    task_manager.add_task

  elsif choice == 2
    task_manager.show_tasks

  elsif choice == 3
    task_manager.remove_task

  elsif choice == 4
    puts "Exiting program..."
    break

  else
    puts "Please enter a valid option."
  end
end
