//
//  MoyaManager.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation
import Moya

let provider = MoyaProvider<Target>(plugins: [NetworkLoggerPlugin(configuration: .init(formatter: .init(responseData: JSONResponseDataFormatter)))])

enum Target {
    // Sample
    case todos
    case hairAnalyzer(image1: UIImage,image2: UIImage,image3: UIImage,image4: UIImage)
    

}

extension Target: TargetType {
    var baseURL: URL {
        switch self {
        case .todos:
            return URL(string: "https://jsonplaceholder.typicode.com")!
       
        default:
            return URL(string: K_API_HAIR_URL)!
        }
    }

    var path: String {
        switch self {
        case .todos:
            return "todos"
        case .hairAnalyzer:
            return "/api/v1/hair_analyzer"
       
       
        }
    }

    var method: Moya.Method {
        switch self {
        case .todos:
            return .get
        default: return .post
        }
    }

    var sampleData: Data {
        return Data()
    }

    var task: Moya.Task {
        switch self {
        case .todos:
            return .requestPlain
        case .hairAnalyzer:
            return .uploadMultipart(self.multipartBody!)
        default:
            return .uploadMultipart(self.multipartBody!)
        }
    }

    var headers: [String: String]? {
        switch self {
        case .todos:
            return nil
        default:
            return ["Content-type": "multipart/form-data"]
        }
    }

    var parameters: [String: Any]? {
        switch self {
        default:
            return nil
        }
    }

    public var parameterEncoding: ParameterEncoding {
        switch self {
        default:
            return JSONEncoding.default
        }
    }

    // put files in MultipartFormData Arry
    var multipartBody: [Moya.MultipartFormData]? {
        switch self {
        case .hairAnalyzer( let image1 ,let image2, let image3, let image4):
            let mimeType: String = "image/jpg"
            let imageData1 = image1.jpegData(compressionQuality: 0.7)!
            let imageProvider1 = Moya.MultipartFormData(provider: .data(imageData1),
                                                       name: "image_1",
                                                       fileName: UUID().uuidString + ".jpg",
                                                       mimeType: mimeType)
            let imageData2 = image2.jpegData(compressionQuality: 0.7)!
            let imageProvider2 = Moya.MultipartFormData(provider: .data(imageData2),
                                                       name: "image_2",
                                                       fileName: UUID().uuidString + ".jpg",
                                                       mimeType: mimeType)
            let imageData3 = image3.jpegData(compressionQuality: 0.7)!
            let imageProvider3 = Moya.MultipartFormData(provider: .data(imageData3),
                                                       name: "image_3",
                                                       fileName: UUID().uuidString + ".jpg",
                                                       mimeType: mimeType)
            let imageData4 = image4.jpegData(compressionQuality: 0.7)!
            let imageProvider4 = Moya.MultipartFormData(provider: .data(imageData4),
                                                       name: "image_4",
                                                       fileName: UUID().uuidString + ".jpg",
                                                       mimeType: mimeType)
            return [imageProvider1,imageProvider2,imageProvider3,imageProvider4]
            
    
      
        default: return nil
        }
    }

    var localLocation: URL {
        return assetDir
    }

    var downloadDestination: DownloadDestination {
        return { _, _ in (self.localLocation, .removePreviousFile) }
    }
}

private func JSONResponseDataFormatter(data: Data) -> String {
    do {
        let dataAsJSON = try JSONSerialization.jsonObject(with: data)
        let prettyData = try JSONSerialization.data(withJSONObject: dataAsJSON, options: .prettyPrinted)
        return String(data: prettyData, encoding: .utf8) ?? String(data: data, encoding: .utf8) ?? ""
    } catch {
        return String(data: data, encoding: .utf8) ?? ""
    }
}

private extension String {
    var urlEscaped: String {
        return self.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed)!
    }
}

private let assetDir: URL = {
    let directoryURLs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
    return directoryURLs.first ?? URL(fileURLWithPath: NSTemporaryDirectory())
}()

public func url(_ route: TargetType) -> String {
    return route.baseURL.appendingPathComponent(route.path).absoluteString
}

// MARK: - Response Handlers

extension Moya.Response {
    func mapNSArray() throws -> NSArray {
        let any = try self.mapJSON()
        guard let array = any as? NSArray else {
            throw MoyaError.jsonMapping(self)
        }
        return array
    }
}

public func convertImageToBase64String(image: UIImage) -> String {
    let strBase64 = image.pngData()?.base64EncodedString()
    return strBase64!
}
