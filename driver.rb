require_relative 'tree'

# Create BST from random array
array = Array.new(15) { rand(1..100) }
tree = Tree.new(array)

puts "Initial tree:"
tree.pretty_print
puts "Balanced? #{tree.balanced?}"

puts "\nLevel order: #{tree.level_order}"
puts "Preorder: #{tree.preorder}"
puts "Inorder: #{tree.inorder}"
puts "Postorder: #{tree.postorder}"

# Unbalance the tree by adding large numbers
[101, 102, 103, 104, 105].each { |num| tree.insert(num) }

puts "\nAfter adding large numbers:"
tree.pretty_print
puts "Balanced? #{tree.balanced?}"

# Rebalance the tree
tree.rebalance
puts "\nAfter rebalancing:"
tree.pretty_print
puts "Balanced? #{tree.balanced?}"

puts "\nLevel order: #{tree.level_order}"
puts "Preorder: #{tree.preorder}"
puts "Inorder: #{tree.inorder}"
puts "Postorder: #{tree.postorder}"
