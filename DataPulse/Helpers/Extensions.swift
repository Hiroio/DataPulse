//
//  Extensions.swift
//  DataPulse
//
//  Created by user on 08.01.2026.
//

import Foundation



extension Date {
    func startOfDay() -> Date {
        return Calendar.current.startOfDay(for: self)
    }

    func endOfDay() -> Date {
        let calendar = Calendar.current
        return calendar.date(bySettingHour: 23, minute: 59, second: 59, of: self)!
    }
    
        func roundedToHour() -> Date {
            let calendar = Calendar.current
            let components = calendar.dateComponents([.year, .month, .day, .hour], from: self)
            return calendar.date(from: components)!
        }

    

}

extension Calendar{
    func startOfWeek(for date: Date) -> Date {
        let components = dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        return self.date(from: components)!
    }
    func endOfWeek(for date: Date) -> Date {
        let components = dateComponents([.yearForWeekOfYear, .weekOfYear], from: date)
        let endofWeek = Calendar.current.date(byAdding: .day, value: 7, to: self.date(from: components)!)!
        return endofWeek
    }
}
