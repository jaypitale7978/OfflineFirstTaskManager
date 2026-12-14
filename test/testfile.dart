void main() {
  String name = 'hello';
 int i =0;
 int j = name.length-1;
 while(i<j){
   if(name[i]==name[j]){
     i++;j--;
   }else{
     print("Not a Palindrome");
     return;
   }
 }
 print("Palindrome");
}
