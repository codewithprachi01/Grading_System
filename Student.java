package com.project.entity;

public class Student {
    private int rollno, age, eng, maths, hindi, sst, science, total;
    private String name, section, grade;

    public Student() {}

    public Student(int rollno, String name, int age, String section,
                   int eng, int maths, int hindi, int sst, int science) {
        this.rollno = rollno;
        this.name = name;
        this.age = age;
        this.section = section;
        this.eng = eng;
        this.maths = maths;
        this.hindi = hindi;
        this.sst = sst;
        this.science = science;
        calculateTotalAndGrade();
    }

    public void calculateTotalAndGrade() {
        this.total = eng + maths + hindi + sst + science;
        int avg = total / 5;
        if(avg >= 90) grade = "A+";
        else if(avg >= 80) grade = "A";
        else if(avg >= 70) grade = "B+";
        else if(avg >= 60) grade = "B";
        else grade = "C";
    }

    // Getters & setters
    public int getRollno() { return rollno; }
    public void setRollno(int rollno) { this.rollno = rollno; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }
    public String getSection() { return section; }
    public void setSection(String section) { this.section = section; }
    public int getEng() { return eng; }
    public void setEng(int eng) { this.eng = eng; }
    public int getMaths() { return maths; }
    public void setMaths(int maths) { this.maths = maths; }
    public int getHindi() { return hindi; }
    public void setHindi(int hindi) { this.hindi = hindi; }
    public int getSst() { return sst; }
    public void setSst(int sst) { this.sst = sst; }
    public int getScience() { return science; }
    public void setScience(int science) { this.science = science; }
    public int getTotal() { return total; }
    public String getGrade() { return grade; }
}
