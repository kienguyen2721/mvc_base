//
//  Hair.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation
import ObjectMapper

public class HairData: NSObject, Mappable {
    // Bắt buộc phải thêm 2 thuộc tính này
    var uid: String = UUID().uuidString
    var createAt: Date = .init()

    var hairAtt: String = ""
    var listImages: [String] = []
    
    // Khai báo những biến mà realm không sử dụng ở đây
    var density: Double = 0.0
    var porosity: Double = 0
    var type: String = ""
    var texture: String = ""
    var volume: String = ""
    var shine: Double = 0
    var scalp_health: Double = 0
    var split_ends: Double = 0
    var breakage: String = ""
    var frizz: String = ""
    var hairloss_stage: Bool = false
    var dandruff: Bool = false
    var risk_of_recession: Double = 0
    var scalp_hair_counts: String = ""
    var hair_loss: Bool = false
    
    var listAdvice: [String] = []

    override init() {
        super.init()
    }

    // Hàm của mappable
    public required convenience init?(map: Map) {
        self.init()
    }

    // Hàm của mappable
    public func mapping(map: Map) {
        density <- map["density"]
        porosity <- map["porosity"]
        type <- map["type"]
        volume <- map["volume"]
        texture <- map["texture"]
        shine <- map["shine"]
        scalp_health <- map["scalp_health"]
        split_ends <- map["split_ends"]
        breakage <- map["breakage"]
        frizz <- map["frizz"]
        hairloss_stage <- map["hairloss_stage"]
        dandruff <- map["dandruff"]
        risk_of_recession <- map["risk_of_recession"]
        scalp_hair_counts <- map["scalp_hair_counts"]
        hair_loss <- map["hair_loss"]
    }
    
   
    func getContent(index: Int) -> String {
        switch index {
        case 0:
            return "\(density)"
        case 1:
            return "\(porosity)"
        case 2:
            return type
        case 3:
            return texture
        case 4:
            return volume
        case 5:
            return "\(shine)"
        case 6:
            return "\(scalp_health)"
        case 7:
            return "\(split_ends)"
        case 8:
            return breakage
        case 9:
            return frizz
        case 10:
            return hairloss_stage ? "Yes" : "None"
        case 11:
            return dandruff ? "Yes" : "None"
        case 12:
            return "\(risk_of_recession)"
        case 13:
            return scalp_hair_counts
        case 14:
            return hair_loss ? "Yes" : "None"
        default:
            return ""
        }
    }
    func getPercent(index: Int) -> Double {
        switch index {
        case 0: return density            // Double
        case 1: return porosity           // Double
        case 5: return shine              // Double
        case 6: return scalp_health       // Double
        case 7: return split_ends         // Double
        case 12: return risk_of_recession // Double
        default:
            return 0.5 // String hoặc Bool trả mặc định 0.5
        }
    }
    func getImage() -> UIImage {
        let images = convertBase64StringsToImages(strings: listImages)
        if  images.count == 0{
            return UIImage()
        }else{
            return images[0]
        }
    }
    func getImageArr() -> [UIImage] {
        let images = convertBase64StringsToImages(strings: listImages)
        if  images.count == 0{
            return []
        }else{
            return images
        }
    }
    func convertBase64StringsToImages(strings: [String]) -> [UIImage] {
        log.debug(strings.count)
        return strings.compactMap { str in
            guard let data = Data(base64Encoded: str) else { return nil }
            return UIImage(data: data)
        }
    }
}
