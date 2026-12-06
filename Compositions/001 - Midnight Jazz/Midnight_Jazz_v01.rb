
# MIDNIGHT JAZZ
# Original 32-bar composition

use_bpm 96
use_random_seed 42

# Piano voicings and walking bass notes
progression = [
  [[:f3,:a3,:c4,:e4],  [:d2,:f2,:a2,:ab2]],
  [[:b3,:f4,:a4,:e5],  [:g2,:b2,:d3,:db3]],
  [[:e3,:g3,:b3,:d4],  [:c3,:g2,:e2,:bb2]],
  [[:g3,:cs4,:e4,:bb4],[:a2,:cs3,:e3,:eb3]],
  
  [[:f3,:a3,:c4,:e4],  [:d3,:c3,:a2,:ab2]],
  [[:b3,:f4,:a4,:e5],  [:g2,:a2,:b2,:e2]],
  [[:a3,:c4,:e4,:g4],  [:f2,:a2,:c3,:g2]],
  [[:ab3,:c4,:eb4,:g4],[:f2,:ab2,:c3,:db3]],
  
  [[:e3,:g3,:b3,:d4],  [:c3,:b2,:g2,:eb2]],
  [[:g3,:b3,:d4,:e4],  [:e2,:g2,:b2,:bb2]],
  [[:g3,:cs4,:e4,:bb4],[:a2,:g2,:e2,:cs2]],
  [[:f3,:a3,:c4,:e4],  [:d2,:f2,:a2,:e2]],
  
  [[:a3,:c4,:e4,:g4],  [:f2,:a2,:c3,:e3]],
  [[:ab3,:c4,:eb4,:g4],[:f2,:ab2,:c3,:ab2]],
  [[:b3,:f4,:a4,:e5],  [:g2,:b2,:d3,:db3]],
  [[:e3,:g3,:b3,:d4],  [:c3,:g2,:e2,:cs2]]
]

# ==========================
# PIANO
# ==========================

in_thread(name: :jazz_piano) do
  use_synth :piano
  
  with_fx :reverb, room: 0.7, mix: 0.3 do
    2.times do
      progression.each do |bar|
        notes = bar[0]
        
        play_chord notes,
          amp: 0.7, release: 1.5
        sleep 1.5
        
        play_chord notes,
          amp: 0.4, release: 0.7
        sleep 1.25
        
        play_chord notes,
          amp: 0.55, release: 1.2
        sleep 1.25
      end
    end
  end
end

# ==========================
# WALKING BASS
# ==========================

in_thread(name: :walking_bass) do
  use_synth :fm
  
  with_fx :lpf, cutoff: 80 do
    2.times do
      progression.each do |bar|
        bar[1].each do |n|
          play n,
            amp: 0.75,
            attack: 0.01,
            release: 0.65,
            depth: 0.8
          sleep 1
        end
      end
    end
  end
end

# ==========================
# SWUNG JAZZ PERCUSSION
# ==========================

32.times do |bar|
  
  4.times do |beat|
    
    # Soft kick
    if beat == 0 || beat == 2
      sample :drum_bass_soft, amp: 0.8
    end
    
    # Snare on beats 2 and 4
    if beat == 1 || beat == 3
      sample :drum_snare_soft,
        amp: 0.45,
        rate: 0.9
    end
    
    # Cymbal pulse
    sample :drum_cymbal_closed,
      amp: rrand(0.2, 0.4),
      rate: 0.9
    
    # Swing timing
    sleep 2.0/3
    
    # Swung offbeat
    if beat == 1 || beat == 3
      sample :drum_cymbal_closed,
        amp: 0.18,
        rate: 1.1
    end
    
    # Occasional ghost note
    if one_in(5)
      sample :drum_snare_soft,
        amp: 0.12
    end
    
    sleep 1.0/3
    
  end
end
