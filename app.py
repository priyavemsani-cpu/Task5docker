"""
Student Management System
A simple application to manage student records
"""

import json
import os

STUDENTS_FILE = "students.json"


def load_students():
    """Load students from JSON file"""
    if os.path.exists(STUDENTS_FILE):
        with open(STUDENTS_FILE, "r") as f:
            return json.load(f)
    return []


def save_students(students):
    """Save students to JSON file"""
    with open(STUDENTS_FILE, "w") as f:
        json.dump(students, f, indent=2)


def add_student(students):
    """Add a new student"""
    print("\n--- Add New Student ---")
    roll_no = input("Enter Roll Number: ").strip()
    
    # Check if student already exists
    if any(s["roll_no"] == roll_no for s in students):
        print(f"❌ Student with Roll No {roll_no} already exists!")
        return
    
    name = input("Enter Student Name: ").strip()
    grade = input("Enter Grade (A/B/C/D/F): ").strip().upper()
    
    if grade not in ["A", "B", "C", "D", "F"]:
        print("❌ Invalid grade! Please enter A, B, C, D, or F")
        return
    
    student = {"roll_no": roll_no, "name": name, "grade": grade}
    students.append(student)
    save_students(students)
    print(f"✅ Student {name} added successfully!")


def view_students(students):
    """View all students"""
    if not students:
        print("\n❌ No students in the system!")
        return
    
    print("\n--- Student List ---")
    print(f"{'Roll No':<12} {'Name':<20} {'Grade':<8}")
    print("-" * 40)
    for student in students:
        print(f"{student['roll_no']:<12} {student['name']:<20} {student['grade']:<8}")


def search_student(students):
    """Search for a student by roll number"""
    print("\n--- Search Student ---")
    roll_no = input("Enter Roll Number to search: ").strip()
    
    for student in students:
        if student["roll_no"] == roll_no:
            print(f"\n✅ Found Student:")
            print(f"  Roll No: {student['roll_no']}")
            print(f"  Name: {student['name']}")
            print(f"  Grade: {student['grade']}")
            return
    
    print(f"❌ Student with Roll No {roll_no} not found!")


def delete_student(students):
    """Delete a student"""
    print("\n--- Delete Student ---")
    roll_no = input("Enter Roll Number to delete: ").strip()
    
    for i, student in enumerate(students):
        if student["roll_no"] == roll_no:
            name = student["name"]
            students.pop(i)
            save_students(students)
            print(f"✅ Student {name} deleted successfully!")
            return
    
    print(f"❌ Student with Roll No {roll_no} not found!")


def display_menu():
    """Display the main menu"""
    print("\n" + "=" * 40)
    print("   Student Management System")
    print("=" * 40)
    print("1. Add Student")
    print("2. View All Students")
    print("3. Search Student")
    print("4. Delete Student")
    print("5. Exit")
    print("=" * 40)


def main():
    """Main function"""
    print("\n🎓 Welcome to Student Management System!")
    
    while True:
        display_menu()
        choice = input("Enter your choice (1-5): ").strip()
        
        students = load_students()
        
        if choice == "1":
            add_student(students)
        elif choice == "2":
            view_students(students)
        elif choice == "3":
            search_student(students)
        elif choice == "4":
            delete_student(students)
        elif choice == "5":
            print("\n👋 Thank you for using Student Management System!")
            break
        else:
            print("❌ Invalid choice! Please enter 1-5")


if __name__ == "__main__":
    main()
