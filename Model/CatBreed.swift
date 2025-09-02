//
//  CatBreed.swift
//  Catograph
//
//  Created by Vira Fitriyani on 03/08/25.
//

import Foundation
import CoreLocation

struct CatBreed: Identifiable, Codable {
    let id = UUID()
    let name: String
    let origin: String
    let description: String
    let size: String
    let coat: String
    let weight: String
    let lifespan: String
    let temperament: String
    let characteristics: String
    let colors: String
    let images: [String]
    let coordinate: CLLocationCoordinate2D
    
    enum CodingKeys: String, CodingKey {
        case name, origin, description, size, coat, weight, lifespan, temperament, characteristics, colors, images
        case latitude, longitude
    }
    
    init(name: String, origin: String, description: String, size: String, coat: String, weight: String, lifespan: String, temperament: String, characteristics: String, colors: String, images: [String], latitude: Double, longitude: Double) {
        self.name = name
        self.origin = origin
        self.description = description
        self.size = size
        self.coat = coat
        self.weight = weight
        self.lifespan = lifespan
        self.temperament = temperament
        self.characteristics = characteristics
        self.colors = colors
        self.images = images
        self.coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        origin = try container.decode(String.self, forKey: .origin)
        description = try container.decode(String.self, forKey: .description)
        size = try container.decode(String.self, forKey: .size)
        coat = try container.decode(String.self, forKey: .coat)
        weight = try container.decode(String.self, forKey: .weight)
        lifespan = try container.decode(String.self, forKey: .lifespan)
        temperament = try container.decode(String.self, forKey: .temperament)
        characteristics = try container.decode(String.self, forKey: .characteristics)
        colors = try container.decode(String.self, forKey: .colors)
        images = try container.decode([String].self, forKey: .images)
        
        let latitude = try container.decode(Double.self, forKey: .latitude)
        let longitude = try container.decode(Double.self, forKey: .longitude)
        coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(origin, forKey: .origin)
        try container.encode(description, forKey: .description)
        try container.encode(size, forKey: .size)
        try container.encode(coat, forKey: .coat)
        try container.encode(weight, forKey: .weight)
        try container.encode(lifespan, forKey: .lifespan)
        try container.encode(temperament, forKey: .temperament)
        try container.encode(characteristics, forKey: .characteristics)
        try container.encode(colors, forKey: .colors)
        try container.encode(images, forKey: .images)
        try container.encode(coordinate.latitude, forKey: .latitude)
        try container.encode(coordinate.longitude, forKey: .longitude)
    }
}
