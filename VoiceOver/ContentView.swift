import SwiftUI

struct HabitTrackerView: View {
    @State private var habits = [
        Habit(name: "Exercise", icon: "figure.run", color: .blue, streak: 5, completed: false),
        Habit(name: "Reading", icon: "book.fill", color: .orange, streak: 12, completed: true),
        Habit(name: "Meditation", icon: "leaf.fill", color: .green, streak: 3, completed: false),
        Habit(name: "Water", icon: "drop.fill", color: .cyan, streak: 8, completed: true)
    ]
    
    @State private var showingStats = false
    
    var completedToday: Int {
        habits.filter { $0.completed }.count
    }
    
    var totalStreak: Int {
        habits.reduce(0) { $0 + $1.streak }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                VStack(spacing: 12) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Your Habits")
                                .font(.title2)
                                .fontWeight(.bold)
                            HStack(spacing: 4) {
                                Image(systemName: "calendar")
                                    .font(.caption)
                                    .accessibilityHidden(true)
                                Text("Today, \(formattedDate())")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .accessibilityElement(children: .combine)
                        .accessibilityAddTraits(.isHeader)
                        
                        Spacer()
                        
                        Button(action: { showingStats.toggle() }) {
                            Image(systemName: "chart.bar.fill")
                                .font(.title3)
                                .foregroundColor(.white)
                                .frame(width: 44, height: 44)
                                .background(Color.purple)
                                .clipShape(Circle())
                        }
                        .accessibilityLabel("View statistics")
                        .accessibilityHint("Opens the detailed statistics screen")
                    }
                    
                    HStack(spacing: 20) {
                        VStack(spacing: 4) {
                            Text("\(completedToday)")
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(.purple)
                            Text("Completed")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("\(completedToday) habits completed today")
                        
                        Divider()
                            .frame(height: 40)
                            .accessibilityHidden(true)
                        
                        VStack(spacing: 4) {
                            Text("\(habits.count)")
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(.orange)
                            Text("Total")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("\(habits.count) total habits")
                        
                        Divider()
                            .frame(height: 40)
                            .accessibilityHidden(true)
                        
                        VStack(spacing: 4) {
                            HStack(spacing: 2) {
                                Image(systemName: "flame.fill")
                                    .foregroundColor(.red)
                                Text("\(totalStreak)")
                                    .font(.system(size: 36, weight: .bold))
                            }
                            Text("Streak")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("Total streak of \(totalStreak) days")
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                }
                .padding()
                .background(Color(.systemBackground))
                
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(habits.indices, id: \.self) { index in
                            HabitCard(habit: $habits[index])
                        }
                    }
                    .padding()
                }
                
                if completedToday == habits.count {
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text("🎉")
                        Text("Awesome! All habits completed!")
                            .fontWeight(.semibold)
                        Text("🎉")
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.yellow.opacity(0.2))
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Achievement unlocked! Awesome! All habits were completed today")
                    .accessibilityAddTraits(.updatesFrequently)
                }
            }
            .navigationBarHidden(true)
        }
    }
    
    func formattedDate() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd"
        return formatter.string(from: Date())
    }
}

struct HabitCard: View {
    @Binding var habit: Habit
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(habit.color.opacity(0.2))
                    .frame(width: 56, height: 56)
                Image(systemName: habit.icon)
                    .font(.title2)
                    .foregroundColor(habit.color)
            }
            .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(habit.name)
                    .font(.headline)
                
                HStack(spacing: 4) {
                    Image(systemName: "flame.fill")
                        .font(.caption)
                        .foregroundColor(.orange)
                        .accessibilityHidden(true)
                    Text("\(habit.streak)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Text("days") // <-- Traduzido
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .accessibilityElement(children: .combine)
            }
            .accessibilityElement(children: .combine)
            
            Spacer()
            
            Button(action: {
                withAnimation(.spring(response: 0.3)) {
                    habit.completed.toggle()
                }
            }) {
                ZStack {
                    Circle()
                        .strokeBorder(habit.color, lineWidth: 2)
                        .frame(width: 32, height: 32)
                    
                    if habit.completed {
                        Circle()
                            .fill(habit.color)
                            .frame(width: 32, height: 32)
                        Image(systemName: "checkmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
            }
            .accessibilityLabel(habit.completed ? "Unmark \(habit.name)" : "Mark \(habit.name) as complete")
            .accessibilityHint(habit.completed ? "Marks the habit as not completed" : "Marks the habit as completed today")
            .accessibilityAddTraits(habit.completed ? [.isButton, .isSelected] : .isButton)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        .accessibilityElement(children: .contain)
    }
}

struct Habit: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let color: Color
    var streak: Int
    var completed: Bool
}
