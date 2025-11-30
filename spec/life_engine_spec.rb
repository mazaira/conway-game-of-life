require_relative '../life_engine'
RSpec.describe LifeEngine do
  FIXTURES = [
    {
      name:      "3×3 Blinker",
      initial:   "***\n...\n...",
      after_1:   ".*.\n.*.\n...",
      after_5:   "...\n...\n..."   # dies
    },
    # {
    #   name:      "4×4 Block (still‑life)",
    #   initial:   "**..\n**..\n....\n....",
    #   after_1:   "**..\n**..\n....\n....",
    #   after_5:   "**..\n**..\n....\n...."
    # },
    # {
    #   name:      "5×5 Toad (period‑2 oscillator, padded)",
    #   initial:   ".....\n..***\n.***.\n.....\n.....",
    #   after_1:   "...*.\n.*..*\n.*..*\n..*..\n.....",
    #   after_5:   "...*.\n.*..*\n.*..*\n..*..\n....."
    # }
  ].freeze

  # -----------------------------------------------------------------
  # 2️⃣  Shared examples – reuse the same expectations for every fixture
  # -----------------------------------------------------------------
  shared_examples "a LifeEngine fixture" do |fixture|
    let(:engine) { LifeEngine.new(fixture[:initial]) }

    it "starts at generation 0 with the correct board (#{fixture[:name]})" do
      expect(engine.generation_number).to eq(0)
      expect(engine.export).to eq(fixture[:initial])
    end

    it "produces the expected board after ONE step (#{fixture[:name]})" do
      engine.step
      expect(engine.generation_number).to eq(1)
      expect(engine.export).to eq(fixture[:after_1])
    end

    it "produces the expected board after FIVE steps (#{fixture[:name]})" do
      engine.step(5)                     # step 5 times in one call
      expect(engine.generation_number).to eq(5)
      expect(engine.export).to eq(fixture[:after_5])
    end
  end

  FIXTURES.each do |fixture|
    context "when using the #{fixture[:name]} board" do
      include_examples "a LifeEngine fixture", fixture
    end
  end
end
# --------------------------------------------------------------
