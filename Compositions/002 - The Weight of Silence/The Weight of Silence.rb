use_bpm 80
use_synth :piano

with_fx :reverb, room: 0.9, mix: 0.5 do
  2.times do
    # A - Reflection
    play [:a3, :c4, :e4], sustain: 1, amp: 0.7
    play :a4
    sleep 0.75
    play :c5
    sleep 0.25
    play :e5
    sleep 1

    play [:g3, :b3, :d4], sustain: 1, amp: 0.7
    play :d5
    sleep 0.5
    play :b4
    sleep 0.55
    play :g4
    sleep 0.95

    play [:f3, :a3, :c4], sustain: 1, amp: 0.7
    play :a4
    sleep 0.75
    play :c5
    sleep 0.75
    play :f5
    sleep 0.5

    play [:e3, :gs3, :b3], sustain: 1, amp: 0.7
    play :e5
    sleep 0.75
    play :b4
    sleep 0.5
    play :gs4
    sleep 0.75

    play [:a3, :c4, :e4], sustain: 3, amp: 0.7
    play :a4
    sleep 1.5
    play :c5
    sleep 0.5
    play :e5
    sleep 2

    play [:d3, :f3, :a3], sustain: 1
    play :f5
    sleep 1
    play :d5
    sleep 1

    play [:e3, :gs3, :b3], sustain: 1
    play :b4
    sleep 1
    play :gs4
    sleep 1

    # B - Intensification
    play [:a2, :a3, :c4, :e4], sustain: 1, amp: 0.8
    play :a4
    sleep 0.5
    play :e5
    sleep 0.5
    play :a5
    sleep 1

    play [:g2, :g3, :b3, :d4], sustain: 1, amp: 0.8
    play :g5
    sleep 0.75
    play :d5
    sleep 0.75
    play :b4
    sleep 0.5

    play [:f3, :a3, :c4, :e4], sustain: 1, amp: 0.8
    play :c5
    sleep 0.5
    play :e5
    sleep 0.5
    play :f5
    sleep 1

    play [:e3, :gs3, :b3, :d4], sustain: 1, amp: 0.8
    play :e5
    sleep 0.75
    play :d5
    sleep 0.5
    play :b4
    sleep 0.75

    play [:d3, :f3, :a3], sustain: 1, amp: 0.8
    play :a5
    sleep 1
    play :f5
    sleep 1

    play [:e3, :gs3, :b3, :d4], sustain: 1, amp: 0.9
    play :e5
    sleep 0.75
    play :b4
    sleep 0.75
    play :gs4
    sleep 0.5

    play [:a2, :a3, :c4, :e4], release: 4, amp: 0.8
    play :a4
    sleep 1
    play :c5
    sleep 0.5
    play :e5
    sleep 0.5
    play :a5, release: 2
    sleep 2
  end

  # Coda - Acceptance
  play [:d3, :f3, :a3, :c4], sustain: 2, amp: 0.65
  play :a5, amp: 0.8
  sleep 0.75
  play :f5, amp: 0.6
  sleep 1.25

  play [:e3, :gs3, :b3, :d4], sustain: 2, amp: 0.6
  play :e5, amp: 0.7
  sleep 1
  play :gs4, amp: 0.5
  sleep 1

  play [:a2, :a3, :c4, :e4], release: 4, amp: 0.65
  play :a4, amp: 0.6
  sleep 1
  play :c5, amp: 0.4
  sleep 1
  play :a4, release: 4, amp: 0.3
  sleep 6
end
