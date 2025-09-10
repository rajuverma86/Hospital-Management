

class A{
     void f1()
{
System.out.println("function1 Executed");
}
void f1(int x){
System.out.println(x);
}
void f1(int x,int y){
System.out.println(x);
System.out.println(y);
}
}
class B{
void f1(){
System.out.println("Child Function Executed");
}
}
class FunO{
public static void main(String[]args){
A a1=new A();
B b1=new B();
a1.f1();
a1.f1(10);
a1.f1(11,20);
b1.f1();
}
}