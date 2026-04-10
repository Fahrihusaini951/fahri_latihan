import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Produk App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ProdukPage(),
    );
  }
}

// MODEL PRODUK
class Produk {
  String kode;
  String nama;
  int harga;

  Produk({required this.kode, required this.nama, required this.harga});
}

// HALAMAN UTAMA
class ProdukPage extends StatefulWidget {
  @override
  _ProdukPageState createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();

  List<Produk> listProduk = [];

  // DATA PRODUK (MASTER)
  List<Produk> masterProduk = [
    Produk(kode: "A001", nama: "Toraja Coffe", harga: 20000),
    Produk(kode: "A002", nama: " Hot Cappucino", harga: 25000),
    Produk(kode: "A003", nama: "Americano", harga: 30000),
    Produk(kode: "A004", nama: "Cafe Latte", harga: 20000),
    Produk(kode: "A005", nama: "Milk Shake", harga: 15000),
    Produk(kode: "A006", nama: "Es Teh", harga: 7000),
    Produk(kode: "A007", nama: "Potato Cheese", harga: 20000),
    Produk(kode: "A008", nama: "Dimsum Chili Oil", harga: 15000),
    Produk(kode: "A009", nama: "Rice Bowl Beef", harga: 30000),
    Produk(kode: "A010", nama: "Nasi Goreng Kebuli", harga: 20000),
  ];

  // FUNCTION PILIH PRODUK
  void pilihProduk() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Pilih Produk"),
          content: Container(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: masterProduk.length,
              itemBuilder: (context, index) {
                final produk = masterProduk[index];
                return ListTile(
                  title: Text("${produk.kode} - ${produk.nama}"),
                  onTap: () {
                    // isi otomatis
                    _kodeController.text = produk.kode;
                    _namaController.text = produk.nama;
                    _hargaController.text = produk.harga.toString();

                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void simpanData() {
    if (_kodeController.text.isEmpty) return;

    setState(() {
      listProduk.add(
        Produk(
          kode: _kodeController.text,
          nama: _namaController.text,
          harga: int.parse(_hargaController.text),
        ),
      );
    });

    _kodeController.clear();
    _namaController.clear();
    _hargaController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Manajemen Produk"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // FORM
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // KODE PRODUK (CLICKABLE)
                    TextField(
                      controller: _kodeController,
                      readOnly: true,
                      onTap: pilihProduk,
                      decoration: InputDecoration(
                        labelText: "Pilih Kode Produk",
                        border: OutlineInputBorder(),
                        suffixIcon: Icon(Icons.search),
                      ),
                    ),

                    SizedBox(height: 10),

                    // NAMA (AUTO)
                    TextField(
                      controller: _namaController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "Nama Produk",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 10),

                    // HARGA (AUTO)
                    TextField(
                      controller: _hargaController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "Harga Produk",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 15),

                    ElevatedButton(
                      onPressed: simpanData,
                      child: Text("Simpan"),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 15),

            // LIST VIEW HASIL INPUT
            Expanded(
              child: listProduk.isEmpty
                  ? Center(child: Text("Belum ada data"))
                  : ListView.builder(
                      itemCount: listProduk.length,
                      itemBuilder: (context, index) {
                        final produk = listProduk[index];

                        return Card(
                          child: ListTile(
                            title: Text(produk.nama),
                            subtitle: Text("Rp ${produk.harga}"),
                            leading: CircleAvatar(child: Text(produk.kode[0])),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DetailProdukPage(produk: produk),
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
      ),
    );
  }
}

// HALAMAN DETAIL
class DetailProdukPage extends StatelessWidget {
  final Produk produk;

  DetailProdukPage({required this.produk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Produk"),
        centerTitle: true,
        elevation: 2,
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 121, 122, 123),
              const Color.fromARGB(255, 199, 82, 82),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ICON PRODUK
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blue,
                    child: Icon(
                      Icons.shopping_cart,
                      color: const Color.fromARGB(255, 250, 250, 250),
                      size: 40,
                    ),
                  ),

                  SizedBox(height: 20),

                  // NAMA PRODUK
                  Text(
                    produk.nama,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  // KODE
                  Text(
                    "Kode: ${produk.kode}",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 103, 26, 26),
                    ),
                  ),

                  SizedBox(height: 20),

                  Divider(),

                  SizedBox(height: 10),

                  // HARGA
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Rp ",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      Text(
                        "${produk.harga}",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  // BUTTON KEMBALI
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back),
                    label: Text("Kembali"),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
