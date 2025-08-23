class Chat {
  String name;
  String? text;
  String? lastmsg;
  String? profileurl;

  Chat({
    required this.name,
    this.text,
    this.lastmsg,
    this.profileurl,
  });
}


final List<Chat> chatss = [
  Chat(name: 'Meghana',profileurl: 'https://tse4.mm.bing.net/th/id/OIP.xfClkp_W2vt6D7ZtZ92EYAHaHa?pid=Api&P=0&h=180',lastmsg: "good!!"),
  Chat(name: 'Archana',profileurl: 'https://tse2.mm.bing.net/th/id/OIP.o06bOWbgPErFg6AzSJclwAHaJQ?pid=Api&P=0&h=180',lastmsg: "Sure! Where?"),
  Chat(name: 'Sapanthi',profileurl: 'https://tse2.mm.bing.net/th/id/OIP.1NjnM8vSp7zdTcqikFUo1AHaEK?pid=Api&P=0&h=180',lastmsg: "Yes, at 5"),
  Chat(name: 'Pravallika',profileurl: 'https://tse2.mm.bing.net/th/id/OIP.o_-Fdcwu7-xtt0mpqbI6egHaL7?pid=Api&P=0&h=180',lastmsg: "yes!! do you need any help?"),
  Chat(name: 'Sai',profileurl: 'https://tse3.mm.bing.net/th/id/OIP.0cy8Uglh_HxKE8G0n-iEWwHaGM?pid=Api&P=0&h=180',lastmsg: "Is there any work??"),
  
];
