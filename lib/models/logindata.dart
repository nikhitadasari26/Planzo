class Userdetails {
  String usernames;
  String useremail;
  String userpassword;
  String profileurl;
  String phonenumber;
  String aboutMe;
  Userdetails({required this.usernames,required this.useremail,required this.userpassword,required this.profileurl,required this.phonenumber, required this.aboutMe});
}
List<Userdetails>userlist=[
  Userdetails(usernames: 'Sapanthi', useremail: 'sapanthi@gmail.com', userpassword: 'sapanthi@123',profileurl:'https://tse4.mm.bing.net/th/id/OIP.xfClkp_W2vt6D7ZtZ92EYAHaHa?pid=Api&P=0&h=180', phonenumber: '1*********', aboutMe: 'Loves to code and travel.'),
  Userdetails(usernames: 'Nikhita', useremail:'nikhita@gmail.com', userpassword: 'nikhita@123',profileurl:'https://tse2.mm.bing.net/th/id/OIP.o06bOWbgPErFg6AzSJclwAHaJQ?pid=Api&P=0&h=180', phonenumber: '2*********', aboutMe: 'A passionate photographer and artist.' ),
  Userdetails(usernames: 'Archana', useremail: 'archana@gmail.com', userpassword: 'archana@123',profileurl:'https://tse4.mm.bing.net/th/id/OIP.xfClkp_W2vt6D7ZtZ92EYAHaHa?pid=Api&P=0&h=180', phonenumber: '3*********', aboutMe: 'Foodie and dog lover.'),
  Userdetails(usernames:'Pravallika' , useremail: 'pravallika@gmail.com', userpassword: 'pravallika@123',profileurl:'https://tse3.mm.bing.net/th/id/OIP.0cy8Uglh_HxKE8G0n-iEWwHaGM?pid=Api&P=0&h=180', phonenumber: '4*********', aboutMe: 'Enjoys hiking and reading books.'),
  Userdetails(usernames: 'Sai_Surya', useremail: 'saisurya@gmail.com' ,userpassword:'saisurya@123',profileurl:'https://tse2.mm.bing.net/th/id/OIP.o_-Fdcwu7-xtt0mpqbI6egHaL7?pid=Api&P=0&h=180', phonenumber: '5*********', aboutMe: 'A tech enthusiast and gamer.'),
  Userdetails(usernames: 'Meghana', useremail: 'meghana@gmail.com', userpassword: 'meghana@123',profileurl:'https://tse2.mm.bing.net/th/id/OIP.o_-Fdcwu7-xtt0mpqbI6egHaL7?pid=Api&P=0&h=180', phonenumber: '6*********', aboutMe: 'Loves music and plays the guitar.')
];
List<Userdetails>matched=[];
