# frozen_string_literal: true

$LOAD_PATH.unshift(File.expand_path('..', __dir__))
require 'snake'

RSpec.describe Snake do
  describe 'constants' do
    it 'has HEAD_COLOR defined' do
      expect(described_class::HEAD_COLOR).to be_a(Integer)
    end

    it 'has HEAD_BOOST_COLOR defined' do
      expect(described_class::HEAD_BOOST_COLOR).to be_a(Integer)
    end

    it 'HEAD_BOOST_COLOR is brighter than HEAD_COLOR' do
      # Both colors are in ARGB format (0xAARRGGBB)
      head_green = (described_class::HEAD_COLOR >> 8) & 0xFF
      boost_green = (described_class::HEAD_BOOST_COLOR >> 8) & 0xFF
      expect(boost_green).to be > head_green
    end

    it 'has SNAKE_COLOR defined' do
      expect(described_class::SNAKE_COLOR).to be_a(Integer)
    end
  end

  describe '#initialize' do
    subject(:snake) { described_class.new(20) }

    it 'starts with 3 segments' do
      expect(snake.segments.length).to eq(3)
    end

    it 'starts facing right' do
      expect(snake.direction).to eq(:right)
    end

    it 'starts in the center of the grid' do
      head_x, head_y = snake.head
      expect(head_x).to eq(10)
      expect(head_y).to eq(10)
    end
  end

  describe '#move' do
    subject(:snake) { described_class.new(20) }

    it 'moves the snake one cell in current direction' do
      original_head = snake.head.dup
      snake.move
      expect(snake.head).not_to eq(original_head)
    end
  end

  describe '#grow' do
    subject(:snake) { described_class.new(20) }

    it 'does not immediately change segment count' do
      expect { snake.grow }.not_to change { snake.segments.length }
    end

    it 'adds a segment on next move' do
      initial_length = snake.segments.length
      snake.grow
      snake.move
      expect(snake.segments.length).to eq(initial_length + 1)
    end
  end
end
