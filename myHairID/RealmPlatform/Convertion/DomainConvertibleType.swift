//
//  DomainConvertibleType.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
protocol DomainConvertibleType {
    associatedtype DomainType
    func asDomain() -> DomainType
}
