import java.util.ArrayList;
import java.util.List;

public class StudentInfo {

    private String name;
    private int age;
    private String studentId;
    private List<String> courses;

    public StudentInfo(String name, int age, String studentId) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.courses = new ArrayList<>();
    }

    // Getter methods
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public List<String> getCourses() {
        return new ArrayList<>(courses); // Return a copy for encapsulation
    }

    // Setter method for name
    public void setName(String name) {
        this.name = name;
    }

    // Method to add a course
    public void enrollCourse(String courseName) {
        if (!courses.contains(courseName)) {
            courses.add(courseName);
            System.out.println("Enrolled in course: " + courseName);
        } else {
            System.out.println("Already enrolled in course: " + courseName);
        }
    }

    // Method to drop a course
    public void dropCourse(String courseName) {
        if (courses.remove(courseName)) {
            System.out.println("Dropped course: " + courseName);
        } else {
            System.out.println("Not enrolled in course: " + courseName);
        }
    }

    // Method to display student information
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + this.name);
        System.out.println("Age: " + this.age);
        System.out.println("Student ID: " + this.studentId);
        System.out.println("Enrolled Courses: " + this.courses);
    }

    public static void main(String[] args) {
        // Example usage
        StudentInfo student1 = new StudentInfo("Alice Johnson", 20, "S001");

        student1.displayInfo();

        student1.enrollCourse("Mathematics");
        student1.enrollCourse("Physics");
        student1.enrollCourse("Mathematics"); // Try to enroll again

        student1.displayInfo();

        student1.dropCourse("Physics");
        student1.dropCourse("Chemistry"); // Try to drop a non-enrolled course

        student1.displayInfo();

        student1.setName("Alice Smith");
        System.out.println("Updated Name: " + student1.getName());
    }
}