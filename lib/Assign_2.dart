class Student{
  String name;
  double mark1;
  double mark2;
  double mark3;
  Student(this.name,this.mark1,this.mark2,this.mark3);
  double total(){
    return mark1+mark2+mark3;
  }
  double average(){
    return (mark1+mark2+mark3)/3;
  }
  void grade(){
    double avg = (mark1+mark2+mark3)/3;
    if (avg>=80){
      print("You Scored A");
    }else if(avg>=60 && avg<80){
      print("You Scored B");
    }else if(avg>=40 && avg<60){
      print("You Scored C");
    }else{
      print("You Scored F");
    }
  }
}
void main(){
  Student student = Student("Raman", 80,90,70);
  print("Total is  ${student.total()}");
  print("Average is ${student.average()}");
  student.grade();

}