//
//  RMHairUseCase.swift
//  myHairID
//
//  Created by Nguyễn Trung Kiên on 13/8/25.
//

import Foundation
import Foundation
import Foundation
import Realm
import RealmSwift

final class RMHairUseCase<RealmRepository>: HairUseCase where RealmRepository: AbstractRepository, RealmRepository.T == HairData {
    let repository: RealmRepository
    
    init(repository: RealmRepository) {
        self.repository = repository
    }
    
    func getAll(complete: @escaping ([HairData]) -> Void) {
        complete(repository.queryAll())
    }
    
    func save(hair: HairData) {
        repository.save(entity: hair)
    }
    
    func delete(hair: HairData) {
        // Code
        repository.delete(entity: hair)
    }
    
    func update(hair: HairData) {
        repository.update(entity: hair)
    }
    
    
    func find(with id: String, complete: @escaping (HairData?) -> Void) {
        let predicate = NSPredicate(format: "uid == %@", id)
        complete(repository.query(with: predicate).first)
    }
}
