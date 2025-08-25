//
//  AccessLimiter.swift
//  Qwen
//
//  Created by Максим Яшин on 25.08.2025.
//


import Foundation


// MARK: - ПРОВЕРКА ЛИМИТОВ
class AccessLimiter {
    private let userDefaults = UserDefaults.standard
    private let maxAccessCount = 100
    private let accessPeriod: TimeInterval = 30 * 24 * 60 * 60 // 30 дней в секундах
    
    private var firstAccessDate: Date? {
        get { userDefaults.object(forKey: "firstAccessDate") as? Date }
        set { userDefaults.set(newValue, forKey: "firstAccessDate") }
    }
    
    private var accessCount: Int {
        get { userDefaults.integer(forKey: "accessCount") }
        set { userDefaults.set(newValue, forKey: "accessCount") }
    }
    
    func checkAccess() -> String? {
        let now = Date()
        
        // Если это первый заход или период истек
        if firstAccessDate == nil || shouldResetCounter(now: now) {
            resetCounter(now: now)
        }
        
        // Проверяем лимит
        if accessCount < maxAccessCount {
            accessCount += 1
            print("Доступ разрешен. Использовано: \(accessCount)/\(maxAccessCount)")
            return nil
        } else {
            print("Лимит исчерпан. Попробуйте снова через \(daysUntilReset(from: firstAccessDate!)) дней")
            return String(daysUntilReset(from: firstAccessDate!))
        }
    }
    
    private func shouldResetCounter(now: Date) -> Bool {
        guard let firstDate = firstAccessDate else { return true }
        
        let timePassed = now.timeIntervalSince(firstDate)
        return timePassed >= accessPeriod
    }
    
    private func resetCounter(now: Date) {
        firstAccessDate = now
        accessCount = 1
        print("Счетчик сброшен. Новый период начат: \(now)")
    }
    
    private func daysUntilReset(from date: Date) -> Int {
        let now = Date()
        let nextResetDate = date.addingTimeInterval(accessPeriod)
        let daysLeft = Calendar.current.dateComponents([.day], from: now, to: nextResetDate).day ?? 0
        return max(0, daysLeft)
    }
    
    // Для отладки
    func getStatus() -> String {
        guard let firstDate = firstAccessDate else { return "Нет данных" }
        
        let used = accessCount
        let daysLeft = daysUntilReset(from: firstDate)
        
        return """
        Использовано: \(used)/\(maxAccessCount)
        Первый заход: \(firstDate)
        Дней до сброса: \(daysLeft)
        """
    }
    
    // Принудительный сброс (для тестов)
    func reset() {
        firstAccessDate = nil
        accessCount = 0
        userDefaults.removeObject(forKey: "firstAccessDate")
        userDefaults.removeObject(forKey: "accessCount")
    }
}
