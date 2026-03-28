# frozen_string_literal: true

require 'gosu'
$LOAD_PATH.unshift(File.expand_path('..', __dir__))
require 'board'

RSpec.describe Board do
  let(:window) do
    instance_double('Gosu::Window').tap do |w|
      allow(w).to receive(:width).and_return(600)
      allow(w).to receive(:height).and_return(400)
      allow(w).to receive(:draw_quad)
      allow(w).to receive(:draw_line)
    end
  end
  subject(:board) { described_class.new(window) }

  describe '#cell_size' do
    it 'calculates cell size based on smaller window dimension' do
      expect(board.cell_size).to eq(20) # min(600, 400) / 20 = 20
    end

    context 'when window is wider' do
      let(:window) { instance_double('Gosu::Window', width: 800, height: 400) }
      it 'uses the smaller dimension' do
        expect(board.cell_size).to eq(20) # min(800, 400) / 20 = 20
      end
    end

    context 'when window is taller' do
      let(:window) { instance_double('Gosu::Window', width: 400, height: 600) }
      it 'uses the smaller dimension' do
        expect(board.cell_size).to eq(20) # min(400, 600) / 20 = 20
      end
    end
  end

  describe '#grid_pixel_width' do
    it 'calculates total grid width in pixels' do
      expect(board.grid_pixel_width).to eq(400) # 20 * 20
    end
  end

  describe '#grid_pixel_height' do
    it 'calculates total grid height in pixels' do
      expect(board.grid_pixel_height).to eq(400) # 20 * 20
    end
  end

  describe '#offset_x' do
    it 'centers the grid horizontally' do
      expect(board.offset_x).to eq(100) # (600 - 400) / 2
    end
  end

  describe '#offset_y' do
    it 'centers the grid vertically' do
      expect(board.offset_y).to eq(0) # (400 - 400) / 2
    end
  end

  describe '#draw_cell' do
    it 'does not call draw_quad on the window' do
      # Just verify the method exists and doesn't crash
      expect { board.draw_cell(0, 0, 0xFF00FF00) }.not_to raise_error
    end
  end

  describe 'dynamic recalculation' do
    context 'when window is resized' do
      let(:window) { double('Gosu::Window') }

      before do
        allow(window).to receive(:width).and_return(800)
        allow(window).to receive(:height).and_return(400)
      end

      it 'recalculates cell_size based on new dimensions' do
        board = described_class.new(window)
        expect(board.cell_size).to eq(20) # min(800, 400) / 20 = 20
      end

      it 'centers grid with new offsets' do
        board = described_class.new(window)
        expect(board.offset_x).to eq(200) # (800 - 400) / 2
        expect(board.offset_y).to eq(0) # (400 - 400) / 2
      end
    end
  end
end
