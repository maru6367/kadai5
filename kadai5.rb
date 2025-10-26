def janken

  puts "最初はグー、じゃんけん"
  puts "[0]:グー\n[1]:チョキ\n[2]:パー"    

  player_hand = gets.to_i

  aite_hand = rand(3)

    if player_hand > 2
     puts "入力された値は無効です"
     return true
    end

  jankens = ["グー","チョキ","パー"]

  puts "あなたの手:#{jankens[player_hand]},相手の手:#{jankens[aite_hand]}"

    if player_hand == aite_hand

      puts  "あいこです"
      return true

    elsif (player_hand == 0 && aite_hand == 1 ) || (player_hand == 1 && aite_hand == 2) || (player_hand == 2 && aite_hand == 0)
      puts "あなたの勝ちです"
    
      return acchimuitehoi("player")

    else 
      puts "あなたの負けです"
      return acchimuitehoi("aite")
    end
end    

#あっちむいてほいの処理a

def acchimuitehoi(winner)

  directions = ["上","下","右","左"]   

  if winner == "player"

     puts "あっちむいてホイ"
     puts "[0]:上,[1]:下,[2]:右,[3]:左"

     player_dir = gets.to_i

    if player_dir > 3
      puts "入力された値は無効です"
      return true
    end   


    aite_dir = rand(4)

    puts "あなた#{directions[player_dir]},あいて#{directions[aite_dir]}"

    if player_dir == aite_dir
      puts "あなたの勝ちです"
      return false
 
    else
     puts "もう一回"
     return true

    end

   else

      puts "あっちむいてホイ"
      puts "[0]:上,[1]:下,[2]:右,[3]:左"

      player_dir = gets.to_i

      if player_dir > 3
        puts "入力された値は無効です"
        return true
      end   

      aite_dir = rand(4)

      puts "あなた#{directions[player_dir]},あいて#{directions[aite_dir]}"

      if player_dir == aite_dir
        puts "あなたの負けです"
        return false

      else
        puts "もう一回"

        return true

      end
   end
end

next_game = true

while next_game
    next_game = janken
end



