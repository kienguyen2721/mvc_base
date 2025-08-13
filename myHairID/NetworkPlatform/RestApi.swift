//
//  RestApi.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//


import Foundation
import ObjectMapper
import SwiftyJSON
import UIKit

class RestAPI: NSObject {
    // Singleton
    static let shared = RestAPI()

    
    
    func testAPI(message: String, key: String) {
          do {
              let decryptData = CryptoUtil.decrypt(key: key,
                                                   message: message)
              guard let data = decryptData else {
                  fatalError("Error")
              }
              let json = try JSON(data: data)
              log.debug("\n=====\n\(json)\n=====END========", context: nil)
          } catch let e {
              fatalError(e.localizedDescription)
          }
      }
    
    // antique
    func getHairAnalysis(image1: UIImage, image2: UIImage, image3: UIImage, image4: UIImage, complete: @escaping ((HairData?) -> Void), failureHandler: @escaping () -> Void)  {
        getResult(apiKey: K_DECODE_HAIR, target: .hairAnalyzer(image1: image1, image2: image2, image3: image3, image4: image4), objectType: DNResponse<HairData>.self) { results in
            if results.data == nil {
                complete(nil)
            } else {
                complete(results.data)
                log.debug(results.data)
            }
        } failureHandler: {
            complete(nil)
        }
    }
    
   
}

private extension RestAPI {
    
    
    /// Hàm call api với API có mã hoá
    func getResult<T: Mappable>(apiKey: String,
                                target: Target,
                                objectType: T.Type,
                                completionHandler: @escaping (T) -> Void,
                                failureHandler: @escaping () -> Void)
    {
        provider.request(target) { result in
            do {
                let response = try result.get()
                let j = try response.mapJSON()
                log.debug(j)
                if let message = j as? String {
                    let decryptData = CryptoUtil.decrypt(key: apiKey,
                                                         message: message)
                    guard let data = decryptData else {
                        failureHandler()
                        return
                    }
                    let json = try JSON(data: data)
                    log.debug("\n===START:\(target.path)===\n\(json)\n=====END========", context: nil)
                    guard let targetObject = T(JSON: json.dictionaryObject!) else { return }
                    completionHandler(targetObject)
                } else {
                    failureHandler()
                }
            } catch {
                failureHandler()
            }
        }
    }

    /// Hàm call api không có mã hoá
    func getResult<T: Mappable>(target: Target,
                                objectType: T.Type,
                                completionHandler: @escaping (T) -> Void,
                                failureHandler: @escaping () -> Void)
    {
        provider.request(target) { result in
            do {
                let response = try result.get()

                let json = try JSON(data: response.data)
                log.debug("\n===START:\(target.path)===\n\(json)\n=====END========", context: nil)
                guard let dic = json.dictionaryObject else { failureHandler(); return }
                guard let targetObject = T(JSON: dic) else { failureHandler(); return }
                completionHandler(targetObject)
            } catch {
                failureHandler()
            }
        }
    }

    // Lẩy mảng
    // Example: https://jsonplaceholder.typicode.com/todos
    func getArray<T: Mappable>(target: Target,
                               objectType: T.Type,
                               completionHandler: @escaping ([T]) -> Void,
                               failureHandler: @escaping () -> Void)
    {
        provider.request(target) { result in
            do {
                let response = try result.get()
                let json = try JSON(data: response.data)
                log.debug("\n===START:\(target.path)===\n\(json)\n=====END========", context: nil)
                let jsonArray = json.arrayValue
                let result = jsonArray.map { T(JSON: $0.dictionaryObject!) }
                completionHandler(result.compactMap { $0 })
            } catch {
                failureHandler()
            }
        }
    }
    
    private func enhance<T: Mappable>(target: Target,
                                            with output: T.Type,
                                            success: @escaping (T) -> Void,
                                            failure: @escaping () -> Void)
    {
        provider.request(target) { result in
            do {
                let response = try result.get()
                print("1",response)
                let json = try response.mapJSON() // Khi dùng API bọ cần mã về UTF 8
                if let message = json as? String {
                    let decryptData = CryptoUtil.decrypt(key: K_API_BASE_URL,
                                                       message: message)
                    guard let data = decryptData else {
                        failure()
                        return
                    }
                    let json = try JSON(data: data)
                    log.debug(json)
                    guard let targetObject = T(JSON: json.dictionaryObject!) else { return }
                    success(targetObject)
                    
                } else {
                    failure()
                }
            } catch {
                failure()
            }
        }
    }

  
}


