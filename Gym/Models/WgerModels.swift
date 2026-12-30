//
//  WgerModels.swift
//  Gym
//
//  Created by Amil Lujinovic on 30. 12. 2026..
//
import Foundation
struct Translate:Codable{
    var name:String
    var language:Int
}
struct ImageStruct:Codable{
    var image:String
}
struct Category:Codable{
    var name:String
}
struct ExerciseElement:Codable,Identifiable{
    var id:Int
    var category:Category
    var images: [ImageStruct]
    var translations:[Translate]
    var englishName:String{
        translations.first(where: { $0.language == 2 })?.name ?? "Unknown"
    }
    var imageURL: URL?{
        guard let first = images.first else { return nil }
        return URL(string: first.image)
    }
}
struct Response:Codable{
    var results:[ExerciseElement]
}
