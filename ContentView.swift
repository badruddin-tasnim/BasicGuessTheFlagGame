//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Badruddin Tasnim on 9/8/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var score = 0
    @State private var finalAlert = false
    @State private var questionAsked = 0
    @State private var endGame = false
    
    var body: some View {
        
        ZStack{
            LinearGradient(colors: [.blue, .purple], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
            
            VStack{
                Spacer()
                Text("Guess The Flag")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.white)
                Spacer()
                VStack(spacing: 15){
                    VStack{
                        Text("Tap the flag of:")
                            .font(.subheadline.weight(.heavy))
                            .foregroundStyle(.secondary)
                        Text(countries[correctAnswer])
                            .font(.largeTitle.weight(.semibold))
                    }
                    
                    ForEach(0..<3){ number in
                        Button{
                            flagTapped(number)
                        } label: {
                            Image(countries[number])
                                .clipShape(.rect(cornerRadius: 16))
                                .shadow(radius: 2)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 30)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                .alert(scoreTitle, isPresented: $showingScore) {
                    Button("Continue", action: continueGame)
                } message: {
                    Text("Your score is now \(score).")
                }
                
                .alert("Game Over", isPresented: $endGame) {
                    Button("Play Again", action: resetGame)
                } message: {
                    Text("Your final score is \(score).")
                }
                
                Spacer()
                Spacer()
                HStack(){
                    Text("Score: \(score)")
                        .foregroundStyle(.white)
                        .font(.title3.bold())
                    Spacer()
                    Text("Question No: \(questionAsked)")
                        .foregroundStyle(.white)
                        .font(.title3.bold())
                }
                .padding()
            }
            .padding()
        }
    }
    
    func flagTapped(_ number: Int) {
        questionAsked += 1

        if number == correctAnswer {
            score += 1
            if questionAsked == 10 {
                endGame = true
            } else {
                askQuestion()
            }
        } else {
            score -= 1
            scoreTitle = "Wrong! That's the flag of \(countries[number])"
            showingScore = true
        }
    }
    
    func askQuestion(){
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
    func continueGame() {
        if questionAsked == 10 {
            endGame = true
        } else {
            askQuestion()
        }
    }
    
    func resetGame(){
            scoreTitle = "Game Over"
            score = 0
            questionAsked = 0
            askQuestion()
    }
    
}

#Preview {
    ContentView()
}
