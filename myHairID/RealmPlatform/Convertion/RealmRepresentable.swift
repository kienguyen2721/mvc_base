//
//  RealmRepresentable.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
protocol RealmRepresentable {
    associatedtype RealmType: DomainConvertibleType
    var uid: String { get }
    func asRealm() -> RealmType
}
