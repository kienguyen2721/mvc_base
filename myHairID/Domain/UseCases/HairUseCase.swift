//
//  HairUseCase.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation
public protocol HairUseCase {
    func getAll(complete: @escaping ([HairData]) -> Void )
    func save(hair: HairData) -> Void
    func delete(hair: HairData) -> Void
    func find(with id: String, complete: @escaping (HairData?) -> Void)
    func update(hair: HairData)
}
