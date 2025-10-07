//
//  Task.swift
//  lab-task-squirrel
//
//  Created by Charlie Hieger on 11/15/22.
//

import UIKit
import CoreLocation

class Task {
    let title: String
    let description: String
    var image: UIImage?
    var imageLocation: CLLocation?
    var isComplete: Bool {
        image != nil
    }
    init(title: String, description: String) {
        self.title = title
        self.description = description
    }

    func set(_ image: UIImage, with location: CLLocation) {
        self.image = image
        self.imageLocation = location
    }
}

extension Task {
    static var mockedTasks: [Task] {
        return [
            Task(title: "Take a walk to relax and find some cats🐈‍⬛",
                 description: "After a long day, it's good to go outside to get some fresh air and light exercise. Don't forget your water bottle!"),
            Task(title: "Arrive to school to study for exams📚",
                 description: "Get to school early with enough time to study for upcoming midterms. Don't forget your backpack and your phone!"),
            Task(title: "Grab a new pair of shoes👞",
                 description: "Head to a shoe store to grab a much needed new pair of shoes. You'll be grateful for it when you start running around the house!")
        ]
    }
}
