import 'package:flutter/material.dart';

void main() { runApp(NutriMuscuApp()); }

class NutriMuscuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriMuscu BF',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.orange, scaffoldBackgroundColor: Color(0xFF111111)),
      home: AccueilPage(),
    );
  }
}

// ---------- BASE 60 ALIMENTS LOCAUX ----------
class Aliment {
  final String nom; final String categorie; final double kcal, prot, gluc, lip, fer;
  Aliment(this.nom, this.categorie, this.kcal, this.prot, this.gluc, this.lip, this.fer);
}

List<Aliment> aliments = [
  Aliment("Riz blanc cuit","Céréale",130,2.7,28,0.3,0.2),
  Aliment("Riz local étuvé","Céréale",135,3,29,0.5,0.4),
  Aliment("Tô (maïs)","Céréale",120,2.5,26,1,0.5),
  Aliment("Tô de mil","Céréale",125,3.5,24,1.5,1.2),
  Aliment("Attiéké","Céréale",150,1.5,35,0.5,0.3),
  Aliment("Couscous de mil","Céréale",140,3,30,1,0.8),
  Aliment("Bouillie de mil","Céréale",90,2,19,1,0.9),
  Aliment("Pain blanc","Céréale",265,9,49,3.2,1.0),
  Aliment("Pâtes cuites","Céréale",158,5.8,31,0.9,0.7),
  Aliment("Igname bouillie","Céréale",118,1.5,28,0.2,0.5),
  Aliment("Patate douce","Céréale",86,1.6,20,0.1,0.6),
  Aliment("Manioc bouilli","Céréale",160,1.4,38,0.3,0.4),
  Aliment("Poulet bicyclette","Protéine",210,28,0,11,1.2),
  Aliment("Poulet de chair","Protéine",195,24,0,10,1.0),
  Aliment("Bœuf grillé","Protéine",250,26,0,15,2.6),
  Aliment("Mouton","Protéine",294,25,0,21,1.8),
  Aliment("Chèvre","Protéine",230,27,0,12,2.0),
  Aliment("Poisson capitaine","Protéine",125,22,0,3,0.8),
  Aliment("Poisson fumé","Protéine",180,30,0,6,1.5),
  Aliment("Sardine","Protéine",208,25,0,11,2.5),
  Aliment("Œuf bouilli","Protéine",155,13,1,11,1.2),
  Aliment("Foie de bœuf","Protéine",135,20,4,3.5,6.5),
  Aliment("Pintade","Protéine",200,26,0,10,1.4),
  Aliment("Dinde","Protéine",189,29,0,7,1.1),
  Aliment("Porc","Protéine",242,27,0,14,1.0),
  Aliment("Haricot blanc","Légumineuse",132,8.9,23,0.5,2.5),
  Aliment("Niébé (haricot local)","Légumineuse",135,9,22,0.8,2.8),
  Aliment("Soumbala","Légumineuse",280,18,20,12,3.0),
  Aliment("Lentilles","Légumineuse",116,9,20,0.4,3.3),
  Aliment("Gombo","Légume",33,1.9,7,0.2,0.8),
  Aliment("Feuilles d'oseille","Légume",25,2,3,0.3,3.5),
  Aliment("Feuilles de baobab","Légume",45,4,6,0.5,4.0),
  Aliment("Chou","Légume",25,1.3,6,0.1,0.5),
  Aliment("Tomate","Légume",18,0.9,3.9,0.2,0.3),
  Aliment("Oignon","Légume",40,1.1,9,0.1,0.2),
  Aliment("Carotte","Légume",41,0.9,10,0.2,0.3),
  Aliment("Aubergine","Légume",25,1,6,0.2,0.2),
  Aliment("Concombre","Légume",15,0.7,3.6,0.1,0.3),
  Aliment("Banane","Fruit",89,1.1,23,0.3,0.3),
  Aliment("Mangue","Fruit",60,0.8,15,0.4,0.2),
  Aliment("Papaye","Fruit",43,0.5,11,0.3,0.3),
  Aliment("Orange","Fruit",47,0.9,12,0.1,0.1),
  Aliment("Avocat","Fruit",160,2,9,15,0.6),
  Aliment("Arachide grillée","Oléagineux",567,26,16,49,2.0),
  Aliment("Pâte d'arachide","Oléagineux",588,25,20,50,1.9),
  Aliment("Graines de sésame","Oléagineux",573,18,23,50,14.5),
  Aliment("Noix de cajou","Oléagineux",553,18,30,44,6.7),
  Aliment("Huile d'arachide","Oléagineux",884,0,0,100,0),
  Aliment("Lait caillé","Laitier",62,3.5,4.7,3.3,0.1),
  Aliment("Yaourt nature","Laitier",61,3.5,4.7,3.3,0.1),
  Aliment("Dattes","Fruit",282,2.5,75,0.4,1.0),
  Aliment("Ananas","Fruit",50,0.5,13,0.1,0.3),
  Aliment("Pastèque","Fruit",30,0.6,8,0.2,0.2),
  Aliment("Citron","Fruit",29,1.1,9,0.3,0.6),
  Aliment("Gingembre","Fruit",80,1.8,18,0.8,0.6),
  Aliment("Piment","Légume",40,1.9,9,0.4,1.0),
  Aliment("Fromage local","Laitier",300,20,2,23,0.5),
  Aliment("Pomme","Fruit",52,0.3,14,0.2,0.1),
  Aliment("Lait en poudre","Laitier",496,26,38,27,0.4),
  Aliment("Beurre de karité","Oléagineux",884,0,0,100,0),
];

// ---------- CALCULATEUR ----------
class Resultat {
  final double mb, tdee, kcal, prot, lip, gluc;
  final int semaines;
  final String fer, magnesium, zinc;
  Resultat(this.mb,this.tdee,this.kcal,this.prot,this.lip,this.gluc,this.semaines,this.fer,this.magnesium,this.zinc);
}

Resultat calculer(String sexe, int age, double taille, double poids, double poidsFinal, String objectif, double coeff){
  double mb = sexe=="Homme" ? (10*poids)+(6.25*taille)-(5*age)+5 : (10*poids)+(6.25*taille)-(5*age)-161;
  double tdee = mb*coeff;
  double kcal = objectif=="Prise de masse" ? tdee*1.12 : objectif=="Sèche" ? tdee*0.85 : tdee;
  double prot = objectif=="Sèche" ? poids*2.2 : objectif=="Prise de masse" ? poids*2.0 : poids*1.8;
  double lip = objectif=="Sèche" ? poids*0.8 : objectif=="Prise de masse" ? poids*0.9 : poids*0.95;
  double gluc = (kcal-(prot*4+lip*9))/4;
  int semaines = ((poidsFinal-poids).abs()/0.5).round();
  String fer = sexe=="Homme" ? "11 mg" : "16 mg";
  String mag = sexe=="Homme" ? "420 mg" : "360 mg";
  String zinc = sexe=="Homme" ? "11 mg" : "8 mg";
  return Resultat(mb,tdee,kcal,prot,lip,gluc,semaines,fer,mag,zinc);
}

// ---------- PAGE 1 : ACCUEIL ----------
class AccueilPage extends StatefulWidget { @override _AccueilPageState createState()=>_AccueilPageState(); }
class _AccueilPageState extends State<AccueilPage> {
  String sexe="Homme"; String objectif="Prise de masse"; String activite="Modéré";
  TextEditingController ageC=TextEditingController(text:"25");
  TextEditingController tailleC=TextEditingController(text:"175");
  TextEditingController poidsC=TextEditingController(text:"75");
  TextEditingController poidsFinalC=TextEditingController(text:"85");

  @override Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title:Text("💪 NutriMuscu BF"), backgroundColor: Colors.orange, centerTitle:true),
      body: SingleChildScrollView(padding:EdgeInsets.all(16), child: Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
        Text("Ton Profil", style:TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.bold)),
        SizedBox(height:12),
        _dropdown("Sexe", sexe, ["Homme","Femme"], (v)=>setState(()=>sexe=v!)),
        _champ("Âge", ageC), _champ("Taille (cm)", tailleC), _champ("Poids actuel (kg)", poidsC), _champ("Poids final souhaité (kg)", poidsFinalC),
        _dropdown("Objectif", objectif, ["Prise de masse","Sèche","Maintien"], (v)=>setState(()=>objectif=v!)),
        _dropdown("Activité", activite, ["Sédentaire","Léger","Modéré","Intense","Très Intense"], (v)=>setState(()=>activite=v!)),
        SizedBox(height:20),
        SizedBox(width:double.infinity, child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, padding:EdgeInsets.all(16)),
          onPressed: (){
            double coeff = activite=="Sédentaire"?1.2 : activite=="Léger"?1.375 : activite=="Modéré"?1.55 : activite=="Intense"?1.725 : 1.9;
            var res = calculer(sexe, int.parse(ageC.text), double.parse(tailleC.text), double.parse(poidsC.text), double.parse(poidsFinalC.text), objectif, coeff);
            Navigator.push(context, MaterialPageRoute(builder: (_)=>ResultatPage(res:res, objectif:objectif, sexe:sexe)));
          },
          child: Text("CALCULER MON PROGRAMME", style:TextStyle(fontSize:18, fontWeight:FontWeight.bold)),
        )),
        SizedBox(height:12),
        SizedBox(width:double.infinity, child: OutlinedButton(onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>AlimentsPage())), child: Text("Voir les 60 Aliments Locaux", style:TextStyle(color:Colors.white)))),
      ])),
    );
  }
  Widget _champ(String label, TextEditingController c){ return Padding(padding:EdgeInsets.only(top:10), child: TextField(controller:c, keyboardType:TextInputType.number, style:TextStyle(color:Colors.white), decoration:InputDecoration(labelText:label, labelStyle:TextStyle(color:Colors.white70), filled:true, fillColor:Color(0xFF222222), border:OutlineInputBorder(borderRadius:BorderRadius.circular(10))))); }
  Widget _dropdown(String label, String val, List<String> items, Function(String?) onCh){ return Padding(padding:EdgeInsets.only(top:10), child: DropdownButtonFormField<String>(value:val, dropdownColor:Color(0xFF222222), style:TextStyle(color:Colors.white), decoration:InputDecoration(labelText:label, labelStyle:TextStyle(color:Colors.white70), filled:true, fillColor:Color(0xFF222222), border:OutlineInputBorder(borderRadius:BorderRadius.circular(10))), items:items.map((e)=>DropdownMenuItem(value:e, child:Text(e))).toList(), onChanged:onCh)); }
}

// ---------- PAGE 2 : RÉSULTAT + PLAN REPAS ----------
class ResultatPage extends StatelessWidget {
  final Resultat res; final String objectif; final String sexe;
  ResultatPage({required this.res, required this'objectif, required this.sexe});
  @override Widget build(BuildContext context){
    String planPetit = objectif=="Sèche" ? "Bouillie de mil légère + 2 œufs + Orange" : "Bouillie de mil + lait + 2 œufs + 1 banane";
    String planDej = objectif=="Sèche" ? "Riz 200g + Poisson capitaine 200g + Chou + Tomate" : "Riz gras + Poulet bicyclette 200g + Sauce tomate + Mangue";
    String planColl = objectif=="Sèche" ? "Pomme + 20g Arachide" : "Arachides grillées 50g + Yaourt + Pain";
    String planDiner = objectif=="Sèche" ? "Haricot + Feuilles de baobab + Poulet 150g" : "Tô + Sauce gombo + Poisson 200g + Feuilles d'oseille";
    return Scaffold(
      appBar: AppBar(title:Text("Ton Programme"), backgroundColor: Colors.orange),
      body: SingleChildScrollView(padding:EdgeInsets.all(16), child: Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
        Text("🎯 Ton Résultat - $objectif", style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold)),
        SizedBox(height:10),
        _ligne("Calories / jour", "${res.kcal.round()} kcal"),
        _ligne("Protéines", "${res.prot.round()} g"),
        _ligne("Glucides", "${res.gluc.round()} g"),
        _ligne("Lipides", "${res.lip.round()} g"),
        _ligne("Métabolisme de base", "${res.mb.round()} kcal"),
        _ligne("Durée estimée", "${res.semaines} semaines"),
        SizedBox(height:16),
        Text("💊 Micronutriments clés", style:TextStyle(color:Colors.orange,fontSize:18,fontWeight:FontWeight.bold)),
        _ligne("Fer", res.fer), _ligne("Magnésium", res.magnesium), _ligne("Zinc", res.zinc), _ligne("Vitamine D", "1500 UI"), _ligne("Calcium", "1000 mg"), _ligne("Vitamine C", "140 mg"),
        SizedBox(height:16),
        Text("🍽️ Ton Plan Repas du Jour", style:TextStyle(color:Colors.orange,fontSize:18,fontWeight:FontWeight.bold)),
        _repas("Petit-déjeuner", planPetit, (res.kcal*0.25).round()),
        _repas("Déjeuner", planDej, (res.kcal*0.32).round()),
        _repas("Collation", planColl, (res.kcal*0.18).round()),
        _repas("Dîner", planDiner, (res.kcal*0.25).round()),
        SizedBox(height:10),
        Text("Ceci est une estimation. Pour un suivi médical, consulte un professionnel de santé.", style:TextStyle(color:Colors.white54, fontSize:12)),
      ])),
    );
  }
  Widget _ligne(String t, String v){ return Container(margin:EdgeInsets.only(top:6), padding:EdgeInsets.all(12), decoration:BoxDecoration(color:Color(0xFF222222), borderRadius:BorderRadius.circular(10)), child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[Text(t, style:TextStyle(color:Colors.white)), Text(v, style:TextStyle(color:Colors.white, fontWeight:FontWeight.bold))])); }
  Widget _repas(String titre, String plat, int kcal){ return Container(margin:EdgeInsets.only(top:8), padding:EdgeInsets.all(12), decoration:BoxDecoration(color:Color(0xFF222222), borderRadius:BorderRadius.circular(10), border:Border(left: BorderSide(color:Colors.orange, width:4))), child: Column(crossAxisAlignment:CrossAxisAlignment.start, children:[Text("$titre - $kcal kcal", style:TextStyle(color:Colors.white, fontWeight:FontWeight.bold)), SizedBox(height:4), Text(plat, style:TextStyle(color:Colors.white70))])); }
}

// ---------- PAGE 3 : ALIMENTS ----------
class AlimentsPage extends StatelessWidget {
  @override Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title:Text("60 Aliments Locaux"), backgroundColor: Colors.orange),
      body: ListView.builder(itemCount: aliments.length, itemBuilder: (c,i){
        var a=aliments[i];
        return ListTile(title:Text(a.nom, style:TextStyle(color:Colors.white)), subtitle:Text("${a.categorie} - Fer: ${a.fer}mg", style:TextStyle(color:Colors.white54)), trailing:Text("${a.kcal.round()} kcal\n${a.prot}g Prot", textAlign:TextAlign.right, style:TextStyle(color:Colors.orange, fontWeight:FontWeight.bold)));
      }),
    );
  }
}
