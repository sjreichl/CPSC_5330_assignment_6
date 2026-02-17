//
//  File.swift
//  assignment_6
//
//  Created by Troy David on 2/17/26.
//

import Foundation

// rates retrieved from xe.com on Feb 17, 2026
var USDtoYen : Float = 153.64171315
var USDtoEuro : Float = 0.84547351
var USDtoAUD : Float = 1.41531245
var USDtoCAD : Float = 1.36543053

func getUSDtoYen(_ usd : Float) -> Float {
    return usd * USDtoYen
}
func getUSDtoEuro(_ usd : Float) -> Float {
    return usd * USDtoEuro
}
func getUSDtoAUD(_ usd : Float) -> Float {
    return usd * USDtoAUD
}
func getUSDtoCAD(_ usd : Float) -> Float {
    return usd * USDtoCAD
}
