require_relative 'node'

class Tree
  attr_accessor :root

  def initialize(array)
    array = array.uniq.sort
    @root = build_tree(array)
  end

  # Build balanced BST recursively
  def build_tree(array)
    return nil if array.empty?
    mid = array.length / 2
    root = Node.new(array[mid])
    root.left = build_tree(array[0...mid])
    root.right = build_tree(array[mid + 1..-1])
    root
  end

  # Insert a value
  def insert(value, node = @root)
    return Node.new(value) if node.nil?
    return node if value == node.data # avoid duplicates

    if value < node.data
      node.left = insert(value, node.left)
    else
      node.right = insert(value, node.right)
    end
    node
  end

  # Delete a value
  def delete(value, node = @root)
    return nil if node.nil?

    if value < node.data
      node.left = delete(value, node.left)
    elsif value > node.data
      node.right = delete(value, node.right)
    else
      # Node with one or no child
      return node.right if node.left.nil?
      return node.left if node.right.nil?

      # Node with two children: find inorder successor
      min_larger_node = find_min(node.right)
      node.data = min_larger_node.data
      node.right = delete(min_larger_node.data, node.right)
    end
    node
  end

  # Find node
  def find(value, node = @root)
    return nil if node.nil?
    return node if node.data == value
    value < node.data ? find(value, node.left) : find(value, node.right)
  end

  # Level order traversal
  def level_order(node = @root, &block)
    return [] if node.nil?
    queue = [node]
    result = []
    until queue.empty?
      current = queue.shift
      block_given? ? yield(current) : result << current.data
      queue << current.left if current.left
      queue << current.right if current.right
    end
    block_given? ? nil : result
  end

  # Preorder traversal
  def preorder(node = @root, result = [], &block)
    return result if node.nil?
    block_given? ? yield(node) : result << node.data
    preorder(node.left, result, &block)
    preorder(node.right, result, &block)
    block_given? ? nil : result
  end

  # Inorder traversal
  def inorder(node = @root, result = [], &block)
    return result if node.nil?
    inorder(node.left, result, &block)
    block_given? ? yield(node) : result << node.data
    inorder(node.right, result, &block)
    block_given? ? nil : result
  end

  # Postorder traversal
  def postorder(node = @root, result = [], &block)
    return result if node.nil?
    postorder(node.left, result, &block)
    postorder(node.right, result, &block)
    block_given? ? yield(node) : result << node.data
    block_given? ? nil : result
  end

  # Height of a node
  def height(node)
    return -1 if node.nil?
    1 + [height(node.left), height(node.right)].max
  end

  # Depth of a value
  def depth(value, node = @root, current_depth = 0)
    return nil if node.nil?
    return current_depth if node.data == value
    if value < node.data
      depth(value, node.left, current_depth + 1)
    else
      depth(value, node.right, current_depth + 1)
    end
  end

  # Check if tree is balanced
  def balanced?(node = @root)
    return true if node.nil?
    left_height = height(node.left)
    right_height = height(node.right)
    return false if (left_height - right_height).abs > 1
    balanced?(node.left) && balanced?(node.right)
  end

  # Rebalance the tree
  def rebalance
    nodes = inorder
    @root = build_tree(nodes)
  end

  # Pretty print
  def pretty_print(node = @root, prefix = '', is_left = true)
    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
  end

  private

  def find_min(node)
    node.left ? find_min(node.left) : node
  end
end
