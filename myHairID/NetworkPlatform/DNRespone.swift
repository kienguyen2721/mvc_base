//
//  DNRespone.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import ObjectMapper

/// Generic response cho API
class DNResponse<T: Mappable>: NSObject, Mappable {
    var error_code: String = ""
    var error_message: String = ""
    var data: T?

    override init() {
        super.init()
    }

    required convenience init?(map: Map) {
        self.init()
    }

    func mapping(map: Map) {
        error_code     <- map["error_code"]
        error_message  <- map["error_message"]
        data           <- map["data"]
    }

    /// Kiểm tra thành công
    var isSuccess: Bool {
        return error_code == "0" || error_code.isEmpty
    }
}
