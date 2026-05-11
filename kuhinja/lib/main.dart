import 'package:flutter/material.dart';

// Glavna funkcija koja pokreće aplikaciju
void main() {
  runApp(RecipeApp());
}

// Glavna klasa aplikacije
class RecipeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moja Kuhinja',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          secondary: Colors.orangeAccent,
        ),
        fontFamily: 'Arial',
      ),
      home: LoginScreen(), // Postavljamo početni ekran na LoginScreen
    );
  }
}

// Ekran za prijavu (Login)
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _login() {
    // Funkcija za prijavu, nema provjere uslova, samo prelazi na glavni ekran
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => RecipeListScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Dobrodošli!',
                style: TextStyle(
                  fontSize: 32,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 32),
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'Korisničko ime',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Lozinka',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                obscureText: true, // Skriva unos u polje za šifru
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: _login,
                child: Text('Prijava'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  textStyle: TextStyle(fontSize: 18),
                ),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegistrationScreen()),
                  );
                },
                child: Text('Registrujte se ovdje'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RegistrationScreen extends StatefulWidget {
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  String _firstName = '';
  String _lastName = '';
  String _username = '';
  String _password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registracija'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              TextFormField(
                decoration: InputDecoration(labelText: 'Ime'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Molimo ukucajte Vaše ime';
                  }
                  return null;
                },
                onSaved: (value) {
                  _firstName = value!;
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Prezime'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Molimo ukucajte Vaše prezime';
                  }
                  return null;
                },
                onSaved: (value) {
                  _lastName = value!;
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Korisničko ime'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Molimo ukucajte željeno korisničko ime';
                  }
                  return null;
                },
                onSaved: (value) {
                  _username = value!;
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Lozinka'),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Molimo ukucajte željenu lozinku';
                  }
                  return null;
                },
                onSaved: (value) {
                  _password = value!;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    // Logic for registration can go here
                    print('First Name: $_firstName');
                    print('Last Name: $_lastName');
                    print('Username: $_username');
                    print('Password: $_password');

                    // After registration, go back to login screen
                    Navigator.pop(context);
                  }
                },
                child: Text('Registrujte se'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Ekran sa listom recepata sa pretragom
class RecipeListScreen extends StatefulWidget {
  @override
  _RecipeListScreenState createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {

  final List<Recipe> recipes = [
    Recipe(
    'Salata Buratta', 
    'Sastojci (za 2 osobe): \n-1 kom Buratta sira \n-pola pakovanja rukole \n-pola pakovanja radiča ili salate po izboru \n-10 cherry paradajza \n-nekoliko orašatih plodova \n-maslinovo ulje \n-soja sos \n-acetto balsamico \n-origano \nPRIPREMA: \n1. Cijeli je postupak vrlo jednostavan. U veliku zdjelu stavite rikolu, radič i cherry rajčice (svaku prerežite po pola). Sve skupa operite i dobro ocijedite. U suhu tavu do tada stavite zapržiti par badema/oraha. \n2. Začinite salatu kvalitetnim maslinovim uljem, žlicom soja sosa, žlicom octa (ja preferiram rižin) i prstohvatom origana. \n3. Rasporedite salatu na veliki plitki tanjur te u sredinu stavite ocijeđenu lopticu buratta sira koju ste tek lagano nagnječili kako bi se lagano krenula razlijevati. \n4. Prošarajte preko cijele salate acetto balsamico, pospite sjeckanim orašastim plodovima.', 
    'assets/images/salata_burrata.jpg',
    'predjelo',
    ),
    Recipe(
    'Kiflice', 
    'Sastojci (za 2 osobe): \n-1 Dolcela Kiflice \n-1 žumance \n-50 ml ulja \n-175 ml tople vode \nZa posip po želji: \n-sezam, mak, kim \nZa posluživanje: \n-maslac \nPRIPREMA: \n1. Pećnicu zagrijte na 180°C (uslove pečenja prilagodite karakteristikama svoje pećnice). Na lim stavite papir za pečenje. \n2. Mješavinu za tijesto uspite u posudu i dodajte instant kvasac iz pakiranja, ulje i vodu. \n3. Sve zajedno miješajte miješalicom (spiralnim nastavcima) 3 minute dok ne dobijete glatko tijesto koje se počinje oblikovati u kuglu. \n4. Tijesto razdijelite na dva dijela, stavite na pobrašnjenu radnu površinu i razvaljajte ih u krugove debljine 3-5 mm. \n5. Svaki dio narežite na 12 trokuta. Zarolajte trokute sa šireg kraja prema užem. \n6. Posložite kiflice na lim i premažite razmućenim žumanjkom. Po želji pospite sjemenkama. \n7. Pecite u pećnici 13-15 minuta.', 
    'assets/images/kiflice.jpg',
    'predjelo',
    ),
    Recipe(
    'Tortellini salata', 
    'Sastojci (za 2 osobe): \n-500 gr tortelina sa sirom \n-1 svježi krastavac \n-1 crvena paprika \n-1 čen bijelog luka \n-50 gr mini rajčica \n-100 gr kiselo vrhnje ili pavlake \n-150 majoneze \n-svježi peršun \n-bibera i soli po ukusu \n-limunovog soka \n-1/2 glavice ljubičastog luka \nPRIPREMA: \n1. Skuvati torteline po upustvu sa pakovanja. Isjeckati luk i papriku na sitnije, mini rajcice prepoloviti a krastavac presjeći na pola te izdubiti sredinu i sitno isjeći. <n2. Pomijesati kiselo vrhnje, majonezu,peršun, so, biber, bijeli luk sitno isjeckan i limunov sok. Promiješati pa dodati torteline i povrce - ponovo promiješati salatu i poslužiti', 
    'assets/images/tortellini_salata.jpg',
    'predjelo',
    ),
    Recipe(
    'Cezar salata', 
    'Sastojci (za 2 osobe): \n-400g pilećeg bijelog mesa \n-zelena salata \n-100g krutona \n-50g parmezana ili kačkavalja \n-3 kašike kisele pavlake \n-2 kašike majoneza \n-1 kašika senfa Podravka \n-2 češnja sitno sjeckanog bijelog luka \n-curry /kari u prahu \n-sok od 1/2 limuna \n-bibera i soli \n-sušeni origano Podravka \nPRIPREMA: \n1. Isjeckati pileće bijelo meso na trakice, začiniti karijem i staviti u tiganj da se proprži. \n2. Malo posoliti i pobiberiti. Kada porumeni sa svih strana, skloniti sa strane. \n3. U posudu staviti iscjepkanu zelenu salatu, preliti sa malo maslinovog ulja. \n4. Pomiješati pavlaku, majonez i senf. Dodati sok od pola limuna, isjeckani bijeli luk, so i origano. Izmiješati sve, pa dodati preko salate. \n5. Dodati krutone i belo meso, izmešati i preko posuti parmezan ili kačkavalj. \n6. Krutoni mogu biti domaći. Stari hljeb isjeckati na sitne kockice, dodati maslinovo ulje i začine po želji (so, čili, susam, biber, aleva paprika, bijeli luk, parmezan..). Dobro izmiješati i rasporediti na pleh obložen pek papirom. Peći na 180 stepeni 15-20 minuta.', 
    'assets/images/cezar_salata.jpg',
    'predjelo',
    ),
    Recipe(
      'Tortilja pizza rolnice',
      'Sastojci (za 4 osobe): \n-6 velikih pšeničnih tortilja \n-oko 100 g Podravka Ketchupa blagog \n-2 kašike Vegeta Maestro Origana \n-200 g Podravka Domaće Fit&Fine šunke \n-200 g naribanog sira po ukusu (npr. Gouda) \n-150 g naribane mozzarelle \nZa sos: \n-200 g kiselog vrhnja \n-100 g naribanog sira po želji \n-2 kašike nasjeckanog peršuna \n-1 kašikica Vegeta Maestro češnjaka \n-sol i papar po ukusu \nPRIPREMA: \n1. Na kraju pospite sve naribanom mozzarellom. \n2. Složite dvije šnite šunke, pospite ribanim sirom i zarolajte preklapajući ivice. \n3. Narežite na 4 jednaka komada i složite u kalup odrezanom stranom prema gore. Ponovite s ostalim tortiljama. \n4. Rernu zagrijte na 190°C, a dno i stranice kalupa za tortu (promjera 24 cm) premažite s malo ulja. \n5. Pecite oko 25 minuta tj. dok se sir ne otopi i zapeče. \n6. Za to vrijeme pripremite sos tako da pomiješate sve sastojke za umak. \n7. Na tortilju nanesite ketchup pa ga pospite s malo origana.',
      'assets/images/tortilja_pizza_rolnice.jpg', 
      'glavno jelo',
    ),
    Recipe(
      'Spaghetti Bolognese',
      'Sastojci (za 4 osobe): \n-500 gr mljevenog mesa \n-1 veća mrkva \n-1 korijen peršuna \n-pola korijena celera \n-4 glavice crvenog luka \n-svežanj peršinovog i celerovog lista \n-500 gr passata rajčice (pasirane rajčice) \n-malo vegete \n-malo papra \nPrilog: 250 gr kvalitetne tjestenine \nPRIPREMA: \n1. Popržite na ulju luk, naribanu mrkvicu, korijen peršuna i pola korijena celera. Kad dobije finu boju, dodajte mljeveno meso, biber i pržite tako 15-ak minuta sve dok meso ne poprimi boju. \n2. Na kraju dodajte jednu passata rajčicu (pasiranu rajčicu), sjeckani peršunov i celerov list, začinite sa vegetom i paprom po ukusu, kuhajte tako par minuta pa sklonite sa štednjaka i poklopite da zadrži toplinu dok kuvate tjesteninu po vašem izboru',
      'assets/images/spaghetti_bolognese.jpg',
      'glavno jelo', 
    ),
    Recipe(
      'Svinjski file',
      'Sastojci (za 3 osobe): \n-500 g svinjskog filea \n-1/2 kašikice soli \n-1/2 kašikice bibera \n-1/2 kašikice češnjaka u prahu \n-1/2 kašikice mljevene slatke crvene paprike \n-1 kašika maslaca \n-suncokretovo ulje \n-Sos: \n-1 kašika meda \n-1 kašika smeđeg šećera \n-3 kašika jabučnog sirćeta \n-2 kašika umaka od soje \n-1/2 kašikice kukuruznog skroba \nPRIPREMA: \n1. Svinjski file očistite od masnoće i žilica te ga natrljajte začinima: solju, biberom, češnjakom u prahu i mljevenom slatkom crvenom paprikom. U široj tavi zagrijte ulje i pržite file sa svih strana da dobije zlatnosmeđu boju. \n2. Zagrijte pećnicu na 180°C.Prebacite file i masnoću u posudu u kojoj će se peći u pećnici.Meso prelijte umakom koji ste napravili od meda, smeđeg šećera, umaka od soje i jabučnog octa.Na meso stavite maslac narezan na listiće.  \n3. File pecite 15 minuta, zatim ga okrenite i pecite još 15 minuta. Pazite da ga ne prepečete jer će meso biti suho.Ako ga kraće pečete u tavi, pecite ga duže u pećnici i obrnuto. \n4. Izvadite file na tanjur i pustite da odmori 2-3 minute prije rezanja.Stavite umak u manju posudu, dodajte kukuruzni škrob i prokuhajte. Meso narežite na šnite i poslužite s sosom.',
      'assets/images/svinjski_file.jpg',
      'glavno jelo', 
    ),
    Recipe(
      'Lazanje',
      'Sastojci (za 3 osobe): \n-300 g mljevenog miješanog mesa \n-200 g Sjeckane rajčice Podravka \n-200 ml vrhnja za kuvanje \n-1 Fant za lazanje \n-100 g sira (gauda, edamer…) \n-8 kora tijesta za lazanje \n-1-sira ribanca \nPRIPREMA: \n1. Na zagrijano ulje stavite mljeveno meso i uz miješanje popecite da dobije blago rumenu boju. Dodajte sjeckanu rajčicu i nastavite pirjati da tekućina prokuha. \n2. Zatim ulijte 600 ml mlake vode, 100 ml vrhnja za kuhanje i umiješajte sadržaj vrećice Fanta. Zagrijte do vrenja uz miješanje da dobijete umak. \n3. Tri vatrostalne posude (najbolje keramičke jer se u njima poslužuje) veličine kore za lazanje blago nauljite. \n4. Stavite prvu koru, dio mesnog umaka i pospite s malo naribanog sira. Slažite tako redom dok ne potrošite sav sadržaj. \n5. Završite redom tijesta za lazanje, prelijte preostalim vrhnjem i pospite sirom ribancem.',
      'assets/images/lazanje.jpg',
      'glavno jelo', 
    ),
    Recipe(
      'Govedji gulaš',
      'Sastojci (za 3 osobe): \n-500g crnog luka \n-500g govedine ili junetine isječene na kocke \n-2-3 kašikice aleve paprike \n-3 lista lovora sušenog \n-1 kašikica kima \n-1 kašikica peršuna sušenog ili svježeg \n-vruće vode za dolivanje \n-3-4-5 kašike paradajz sosa \n-prstohvat bosiljka, so, biber po ukusu \n-za prilog pire krompir ili skuvana tjestenina \n-1 dcl crnog vina (nije obavezno, samo ukoliko želite) \nPRIPREMA: \n1. Crni luk iseckajte pa proprzite na malo ulja u dubljoj serpi, posolite luk slobodno, da pusti malo svoje vode i da omeksa, kad ste ga proprzili dodajte malo vode i nastavite dinstanje uz povremeno mesanje i dolivanje vode (ovaj deo sa lukom treba da traje nekih pola sata otplike)... zatim dodajte alevu papriku, lovorov list, kim, persun i promesajte. Dodajte iseceno meso prodinstajte par minuta sve zajedno uz mesanje i nalijte vrucom vodom (mozete sada dodati i deci crnog vina ukoliko imate)  da ogrezne sve i kuvajte na srednjoj vatri narednih sat i po, naravno uz povremeno mesanje i dolivanje vode koja je uvrila...  Posle tih sat i po otprilike, posolite gulas po ukusu, i dodate par kasika paradajz sosa,  promesate, dodate i bibera po ukusu i prstohvat bosiljka... promesate, krcate jos nekih 15 minuta, zatim iskljucite ringlu i ostavite gulas na njoj poklopljen da se krcka dok sasvim ne prestane proces kuvanja (to bude sigurno jos nekih 15 minuta) ...',
      'assets/images/govedji_gulas.jpg',
      'glavno jelo', 
    ),
    Recipe(
      'Biftek',
      'Sastojci (za 4 osobe): \n-4 bifteka (debljine 2-3 cm) (600 g) \n-Vegeta Maestro šareni papar \n-1 Vegeta Grill marinada s pivom \n-ulje za premazivanje grilla \n-Za zapečenu palentu: \n-1 kašika maslinova ulja \n-1 kašika maslaca \n-1 češanj češnjaka \n-400 ml vode \n-300 ml mlijeko \n-1 kašikica soli \n-Vegeta Maestro crni papar \n-250 g Zlato polje palente \nPRIPREMA: \n1. Bifteke dobro popaprite i prelijte Grill tekućom marinadom. Pustite ih neka odstoje 30 minuta ili duže. \n2. Dobro zagrijani roštilj premažite uljem, stavite bifteke pa ih s obiju strana pecite tako da se izvana zapeku, a iznutra ostanu ružičasti. \n3. Kad su gotovi, stavite ih u toplu posudu i pustite neka odstoje 10 minuta. \n4. Ugrijte maslinovo ulje i na njemu rastopite maslac. \n5. Dodajte češnjak, kratko popecite, a zatim ulijte vodu i mlijeko. \n6. Posolite i popaprite po želji. \n7. Kad proključa, uspite palentu i miješajte još oko 2 minute. \n8. U namašćenu posudu za pečenje izlijte kuhanu palentu i ostavite da se ohladi. \n9. Palentu izrežite na komade i zapecite na grillu.',
      'assets/images/biftek.jpg',
      'glavno jelo', 
    ),
    Recipe(
      'Piletina u limunu i senfu',
      'Sastojci (za 4 osobe): \n-8 kom pilećih bataka \n-3 kasike senfa \n-4 kasike soja sosa \n-800 grama mladog krompira \n-2 kom tikvice \n-4 kom mrkve \n-1/2 limuna \n-origano sušeni \n-soli (po potrebi) \n-crni biber mljeveni \n-suncokretovo ulje \n-grančica ruzmarina \nPRIPREMA: \n1. Oprane i osusene pilece batake staviti u posudu. Dodati so, senf, soja sos, naribanu koricu limuna i sok od pola limuna. Sve dobro izmijesajte, dodajte ruzmarin, origano, poklopite i ostavite u frizideru nekoliko sati. \n2. Mrkvu ogulite, operite i prerezite po duzini. Mladi krompir operite, narezite i dodajte mrkvu, so, ulje, majcinu dusicu i stavite u posudu za pecenje. Pored povrca stavite mariniranu piletinu, poprskajte je uljem i pecite 30 min na 200. \n3. Tikvice operite i narezite na trakice. U piletinu i povrce dodajte posoljene tikvice i pojacajte temperaturu na 220, pecite jos 15 minuta. posluzite toplo uz salatu',
      'assets/images/piletina_limun_senf.jpg',
      'glavno jelo',
    ),
    Recipe(
      'Torta s kikiriki puterom i čokoladom',
      'Sastojci (za 10 osoba): \nZa podlogu: \n-220 g kakao keksa \n-120 g maslaca \n-2-3 kašike mlijeka \n-Za kremu od kikiriki putera: \n-250 g Lino Lada Kikiriki putera creamy \n-100 g krem sira \n-100 g šećera u prahu \n-½ Dolcela Mljevene želatine (5 g) \n-400 ml slatkog vrhnja \n-Za čokoladnu kremu: \n-120 ml slatkog vrhnja \n-100 g čokolade za kuvanje \n-20 g kakaa u prahu \n-2 kašike šećera u prahu \n-400 ml mlijeka \n-1 Dolcela Parfe krema čokolada \n-Za ganache glazuru: \n-150 ml slatkog vrhnja \n-150 g čokolade za kuhanje \nPRIPREMA: \n1. Za podlogu, kakao kekse sameljite, dodajte otopljen i malo ohlađen maslac, mlijeko i žlicom sve dobro izmiješajte u mrvičastu smjesu. \n2. Kalup promjera 24 cm obložite alu folijom i žlicom dobro utisnite podlogu od keksa. \n3. Lijepo poravnajte i stavite u hladnjak dok pripremate kremu od kikiriki maslaca. \n4. Za kremu od kikiriki maslaca, u posudu stavite omekšali kikiriki maslac (po potrebi ga zagrijte par sekundi u mikrovalnoj pećnici). \n5. Dodajte krem sir sobne temperature, šećer u prahu i sve kratko izmiksajte da se poveže. \n6. U drugoj posudi umutite slatko vrhnje u mekši šlag, dodajte jednu po jednu žlicu u kikiriki maslac i miješajte ručno dok se sve ne sjedini u pjenastu kremu. \n7. Želatinu pomiješajte sa dvije žlice hladne vode. Ostaviti bubriti 10 minuta. \n8. Miješajući zagrijavajte (ne kuhati) dok se želatina potpuno ne otopi. \n9. Dodajte je u kremu tako što u želatinu dodate najprije 2-3 žlice kreme, dobro sjedinite žicom pa ulijte u ostatak kreme i sve dobro izmiješate. \n10. Stavite kremu na podlogu od keksa i ostavite u hladnjaku na najmanje pola sata da se ohladi i stegne. \n11. Za čokoladnu kremu, zagrijte slatko vrhnje do vrenja, dodajte čokoladu izlomljenu na kocke i sve dobro izmiješajte žicom u glatku smjesu. Kratko prohladite. \n12. U posebnu posudu ulijte mlijeko, Parfe kremu čokolada, kakao i šećer u prahu pa žicom dobro promiješajte. \n13. Dodajte smjesu čokolade i slatkog vrhnja pa mikserom sve dobro umutite 5 minuta u glatku i pjenastu kremu. \n14. Odmah prelijte preko ohlađene kreme od kikiriki maslaca i brzo poravnajte. Stavite u hladnjak na barem pola sata. \n15. Za čokoladnu ganache glazuru, zagrijte slatko vrhnje do vrenja, dodajte čokoladu izlomljenu na kocke i miješajte žicom dok se ne otopi. \n16. Prelijte preko ohlađene čokoladne kreme i stavite tortu u hladnjak na barem par sati ili preko noći.',
      'assets/images/kikiriki_puter_cokolada_torta.jpg',
      'dezert',
    ),
    Recipe(
      'Slatki francuski tost',
      'Sastojci (za 4 osobe): \n-8 šnita tosta \n-75 g omekšalog maslaca \n-2 Dolcela Cimet šećera \n-2 jaja \n-50 ml mlijeka \nZa prženje: \n-1 kašika maslaca \n-2 kašike ulja \nZa posip: \n-100 g kristal šećera \n-1 Dolcela Cimet šećer \nZa preliv: \n-100 g kremastog sira \n-sok ½ limuna \n-50 g šećera u prahu \nPRIPREMA: \n1. Izmiješajte omekšali maslac i dva cimet šećera. \n2. Svakoj šniti tost kruha odrežite rubove (kore) pa je razvaljajte. Premažite namazom od cimet-maslacem pa zarolajte. \n3. Izmiješajte jaja i mlijeko pa svaku rolicu umočite u ovu mješavinu. \n4. Pržite na zagrijanoj mješavini maslaca i ulja na srednje jakoj vatri dok rolice ne dobiju lijepu boju sa svih strana. \n5. Vruće rolice odmah uvaljajte u mješavinu šećera i cimet šećera. \n6. Za preliv pomiješajte kremasti sir, limunov sok i šećeru prahu te njime ukrasite svaku rolicu.',
      'assets/images/slatki_francuski_tost.jpg',
      'dezert',
    ),
    Recipe(
      'Nutella kocke',
      'Sastojci (za 4 osobe): \nBiskvit: \n-2 jaja \n-80 g šećera \n-1 prstohvat soli \n-100 ml jogurta \n-75 ml ulja \n-30 g mljevenih prženih lješnjaka \n-70 g glatkog brašna \n-1 prašak za pecivo \n-15 g kakaa \n-Preliv: \n-2 žlice vode \n-1 žličica šećera \n-Krema: \n-250 g mascarpone sira \n-100 g Nutelle \n-1 list želatine \n-250 g vrhnja za šlag \n-Ganache: \n-100 g čokolade za kuhanje  \nPRIPREMA: 1. Biskvit: \nKalup veličine 30 x 20 cm obložite papirom za pečenje. U manju zdjelu prosijte brašno, prašak za pecivo i kakao. Od bjelanjaka i prstohvata soli istucite čvrsti snijeg. U drugoj posudi umutite žumanjke sa šećerom. Dodajte jogurt i ulje, mljevene lješnjake i smjesu brašna. Tijesto izlijte u kalup i poravnajte. Pecite 20 minuta na 180°C. Biskvit okrenite da donja strana bude gore i tako vratite u kalup. Pustite da se ohladi. \n2. Preliv: \nProkuhajte vodu i šećer pa kistom premažite ohlađeni biskvit. \n3. Krema: \nŽelatinu namočite u hladnoj vodi da omekša. Odvojite 2-3 žlice vrhnja za šlag i zagrijte da bude toplo. Maknite s vatre, dodajte ocijeđenu želatinu i miješajte dok se želatina ne otopi. Pustite da se ohladi. Mascarpone sir i Nutellu kratko izmiksajte. Nemojte previše miksati jer će mascarpone postati vodenast. Dodajte želatinu i tučeno vrhnje za šlag i lagano izmiješajte. Kremu stavite na biskvit, poravnajte i spremite u hladnjak da se malo stegne. \n 4. Ganache: \nZagrijte vrhnje za šlag i izlomljenu čokoladu na laganoj vatri uz stalno miješanje dok se čokolada ne otopi. Smjesa ne smije prokuhati. Kad se čokolada otopi, maknite posudu s vatre. Ohladite 2-3 minute pa prelijte preko kreme. Poravnajte i spremite u hladnjak na par sati da se krema stegne.\n-100 g vrhnja za šlag \nPRIPREMA: \n1. Izmiksati butter i secer. Zatim dodati jedno po jedno jaje.Brasno,kakao, prasak i soll Izmjesati i dodati pola kolicine smjesi od jaja , zatim Malo mlijeka  pa ostatak brasna i mlijeka. \nSmjesu prepoloviti na dva jednaka dijela, najbolje dvije iste posude i peci svaki Biskuit posebno. U zagrijanoj rerni na 180° \n Ganache: \n1. Za ganache ugrijati 300 ili 400 ml slatkog vrhnja i preliti po 400 g izlomljene cokolade,izmjesati da se cokolada otopi pa dodati 50 g buttera. Ostaviti se ohladi ali da bude jos tecno za vrijeme premazivanja. \nKrema: \n1. Za kremu je potrebno umutiti 250 ml vrnja , zatim umiksati 500 g mascarpone i na kraju 4 kasike nutelle. \n2. Slaganje : Biskvit, ganache, krema od nutelle,ganache, biskvit, ganache.',
      'assets/images/nutella_kocke.jpg',
      'dezert',
    ),
    Recipe(
      'Čokoladni kolač',
      'Sastojci (za 10 osoba): \n-500 g gustog jogurta \n-3 čaše šećera kristala \n-3 čaše brašna \n-3 kasike kakaoa \n-3 čajne sode bikarbone \n-1 čaša ulja \n-1 čaša sjeckanih oraha \nZa preliv: \n-10 kašika mlijeka \n-10 kašika vode \n-100 g maslaca \n-150 g cokolade \nPRIPREMA: \n1. U jogurt stavite secer i umutite i zatim dodajte brasno sodu bikarbonu i ostale sastojke. Umutite u homogenu smjesu, te ispecite u pecnici sa grijacima na 200 C ca 40 minuta. \n2. Na srednjoj vatri otopite sastojke za preliv i sjedinite u glatku smjesu kojom cete preliti prohladjen kolac. \n3. Pecen kolac izbockajte viljuskom i zalijte sa zaljevom i pustite preko noci da se potpuno ohladi zatim dekorisite po zelji i uzivajte.',
      'assets/images/cokoladni_kolac.jpg',
      'dezert',
    ),
  ];

  // Stanja za pretragu
  String searchQuery = '';
  List<Recipe> filteredRecipes = [];

  @override
  void initState() {
    super.initState();
    filteredRecipes = recipes; // U početku prikazuje sve recepte
  }

  void _filterRecipes(String query) {
  setState(() {
    searchQuery = query.toLowerCase();
    if (searchQuery.isEmpty) {
      filteredRecipes = recipes;
    } else {
      filteredRecipes = recipes.where((recipe) {
        return recipe.title.toLowerCase().contains(searchQuery) ||
               recipe.category.toLowerCase().contains(searchQuery);
      }).toList();
    }
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Moja Kuhinja'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'Pretraga',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                _filterRecipes(value);
              },
            ),
          ),

          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                _filterRecipes('predjelo');
              },
              child: Text('Predjela'),
            ),
            SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                _filterRecipes('glavno jelo');
              },
              child: Text('Glavna jela'),
            ),
            SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                _filterRecipes('dezert');
              },
              child: Text('Dezerti'),
            ),
          ],
        ),

          //Lista recepata
          Expanded(
            child: ListView.builder(
              itemCount: filteredRecipes.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(filteredRecipes[index].imageUrl),
                    ),
                    title: Text(filteredRecipes[index].title),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeDetailScreen(recipe: filteredRecipes[index]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Model za recept
class Recipe {
  final String title;
  final String description;
  final String imageUrl;
  final String category;

  Recipe(this.title, this.description, this.imageUrl, this.category);
}

// Ekran za detalje recepta
class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;

  RecipeDetailScreen({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.title),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              recipe.imageUrl,
              fit: BoxFit.cover,
              color: Colors.black.withOpacity(0.5),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  Text(
                    recipe.title,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    recipe.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


