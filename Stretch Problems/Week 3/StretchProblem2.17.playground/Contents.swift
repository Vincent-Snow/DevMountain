//: Playground - noun: a place where people can play

import UIKit

enum HandShape {
    case rock
    case paper
    case scissors
}

enum MatchResult {
    case win
    case lose
    case draw
}

func match(player1: HandShape, player2: HandShape) -> MatchResult {
    switch (player1, player2) {
    case (.rock, .rock), (.scissors, .scissors), (.paper, .paper) :
        return .draw
    case (.rock, .scissors), (.paper, .rock), (.scissors, .paper) :
        return .win
    default:
        return .lose
    }
}

match(.rock, player2: .paper)
match(.scissors, player2: .paper)