require "spec"
require "../src/ara5638"

describe Ara5638 do
  it "identifies itself in three languages" do
    Ara5638.summary("en").should contain("ARA 5638")
    Ara5638.summary("pt").should contain("ARA 5638")
    Ara5638.summary("es").should contain("ARA 5638")
  end

  it "has ideas in EN, PT and ES" do
    Ara5638::IDEAS.size.should eq(4)
    Ara5638::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5638.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5638::Task.new("a", true), Ara5638::Task.new("b")]
    Ara5638.tasks_done(tasks).should eq(1)
    guests = [Ara5638::Guest.new("Ana", 1, true), Ara5638::Guest.new("Bob", 2)]
    Ara5638.confirmed_count(guests).should eq(1)
    Ara5638.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5638.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5638::Moment.new("20:00", "toast"), Ara5638::Moment.new("19:00", "arrival")]
    Ara5638.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5638.search_ideas("", "en").size.should eq(4)
    Ara5638.privacy_note("en").should contain("device")
    Ara5638.privacy_note("pt").should contain("aparelho")
    Ara5638.privacy_note("es").should contain("dispositivo")
  end
end
