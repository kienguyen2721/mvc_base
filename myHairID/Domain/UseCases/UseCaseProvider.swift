//
//  UseCaseProvider.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation
public protocol UseCaseProvider {
    // Với mỗi Model được liệt kê ở Domain, chúng ta cần định nghĩa hàm tạo ra UseCase tương ứng
   
    
    func makeHairDataUseCase() -> HairUseCase
}
