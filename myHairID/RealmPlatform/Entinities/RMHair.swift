//
//  RMHair.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation

import Foundation
import Foundation
import RealmSwift
import Realm

class RMHair: Object {
    @Persisted(primaryKey: true) var uid: String = UUID().uuidString
    @Persisted var createAt: Date = Date()
    
    @Persisted var hairAtt: String = ""

    @Persisted var density: Double = 0.7
    @Persisted var porosity: Double = 0
    @Persisted var type: String = ""
    @Persisted var texture: String = ""
    @Persisted var volume: String = ""
    @Persisted var shine: Double = 0
    @Persisted var scalp_health: Double = 0
    @Persisted var split_ends: Double = 0
    @Persisted var breakage: String = ""
    @Persisted var frizz: String = ""
    @Persisted var hairloss_stage: Bool = false
    @Persisted var dandruff: Bool = false
    @Persisted var risk_of_recession: Double = 0
    @Persisted var scalp_hair_counts: String = ""
    @Persisted var hair_loss: Bool = false

    @Persisted var listImages: List<String>  = List<String>()

    override init() {
        super.init()
    }
}
extension RMHair: DomainConvertibleType {
    func asDomain() -> HairData {
        let hair = HairData()
        hair.uid = uid
        hair.createAt = createAt
        hair.hairAtt = hairAtt
        hair.density = density
        hair.porosity = porosity
        hair.type = type
        hair.texture = texture
        hair.volume = volume
        hair.shine = shine
        hair.scalp_health = scalp_health
        hair.split_ends = split_ends
        hair.breakage = breakage
        hair.frizz = frizz
        hair.hairloss_stage = hairloss_stage
        hair.dandruff = dandruff
        hair.risk_of_recession = risk_of_recession
        hair.scalp_hair_counts = scalp_hair_counts
        hair.hair_loss = hair_loss
        hair.listImages = listImages.map { $0 }

        return hair
    }
}

extension HairData: RealmRepresentable {
    func asRealm() -> RMHair {
        let hair = RMHair()
        hair.uid = uid
        hair.createAt = createAt
        hair.hairAtt = hairAtt
        hair.density = density
        hair.porosity = porosity
        hair.type = type
        hair.texture = texture
        hair.volume = volume
        hair.shine = shine
        hair.scalp_health = scalp_health
        hair.split_ends = split_ends
        hair.breakage = breakage
        hair.frizz = frizz
        hair.hairloss_stage = hairloss_stage
        hair.dandruff = dandruff
        hair.risk_of_recession = risk_of_recession
        hair.scalp_hair_counts = scalp_hair_counts
        hair.hair_loss = hair_loss
        hair.listImages.append(objectsIn: listImages)

        return hair
    }
}

