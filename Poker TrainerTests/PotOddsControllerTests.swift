//
//  PotOddsControllerTests.swift
//  Poker TrainerTests
//

import Testing
@testable import Poker_Trainer

struct PotOddsControllerTests {

    @Test func testCalculatePotOdds_TwoToOne() async throws {
        let controller = PotOddsController()
        let result = controller.calculatePotOdds(pot: 100, bet: 50)
        #expect(abs(result - 0.333) < 0.01) // 33.3%
    }

    @Test func testCalculatePotOdds_ThreeToOne() async throws {
        let controller = PotOddsController()
        let result = controller.calculatePotOdds(pot: 100, bet: 25)
        #expect(abs(result - 0.20) < 0.01) // 20%
    }

    @Test func testCalculatePotOdds_FourToOne() async throws {
        let controller = PotOddsController()
        let result = controller.calculatePotOdds(pot: 200, bet: 40)
        #expect(abs(result - 0.166) < 0.01) // 16.6%
    }

    @Test func testIsProfitableCall_WhenEquityHigher() async throws {
        let controller = PotOddsController()
        let potOdds = 0.20 // need 20%
        let equity = 0.35 // have 35%
        let result = controller.isProfitableCall(potOdds: potOdds, equity: equity)
        #expect(result == true)
    }

    @Test func testIsProfitableCall_WhenEquityLower() async throws {
        let controller = PotOddsController()
        let potOdds = 0.33 // need 33%
        let equity = 0.20 // have 20%
        let result = controller.isProfitableCall(potOdds: potOdds, equity: equity)
        #expect(result == false)
    }

    @Test func testIsProfitableCall_WhenEquityEqual() async throws {
        let controller = PotOddsController()
        let potOdds = 0.25 // need 25%
        let equity = 0.25 // have 25%
        let result = controller.isProfitableCall(potOdds: potOdds, equity: equity)
        #expect(result == true) // Break-even is acceptable
    }
}
