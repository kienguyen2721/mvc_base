//
//  RMUseCaseProvider.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
//
//  RMUseCaseProvider.swift
//  mvcsample
//
//  Created by dongnguyen on 18/12/2022.
//

import Foundation
import Realm
import RealmSwift

/*
 // When you open the realm, specify that the schema
 // is now using a newer version.
 let config = Realm.Configuration(
     schemaVersion: 2)
 // Use this configuration when opening realms
 Realm.Configuration.defaultConfiguration = config
 let realm = try! Realm()
 **/

final class RMUseCaseProvider: UseCaseProvider {
    
    private let configuration: Realm.Configuration
    public init(configuration: Realm.Configuration = Realm.Configuration(schemaVersion: K_SchemaVersion)) {
        let username = "barefeets" // The realm name
        var config = configuration
        config.fileURL!.deleteLastPathComponent()
        config.fileURL!.appendPathComponent(username)
        config.fileURL!.appendPathExtension("realm")
        self.configuration = config
    }

  
    func makeHairDataUseCase() -> any HairUseCase {
        let respository = RealmRepository<HairData>.init(configuration: configuration)
        return RMHairUseCase(repository: respository)
    }
    
}
