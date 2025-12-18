import 'package:final_project/controller/properti_controller.dart';
import 'package:final_project/model/properti.dart';
import 'package:final_project/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:final_project/screens/addProperti.dart';
import 'package:final_project/screens/editProperti.dart';

class HomeView extends StatefulWidget {
  @override
  _PropertyListViewState createState() => _PropertyListViewState();
}

class _PropertyListViewState extends State<HomeView> {
  PropertyController _controller = PropertyController();
  List<Property> _properties = [];

  @override
  void initState() {
    super.initState();
    _loadProperties();
  }

  void _loadProperties() async {
    List<Property> properties = await _controller.fetchProperties();
    setState(() {
      _properties = properties;
    });
  }

  Future<void> _deleteProperty(int id) async {
    await _controller.deleteProperty(id);
    _loadProperties();
  }

  void _navigateToAddProperty() async {
    Property? newProperty = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddPropertyView()),
    );

    if (newProperty != null) {
      setState(() {
        _properties.add(newProperty);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Properti'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Beranda'),
              onTap: () {
                Navigator.pop(context);
                // Navigasi ke beranda atau halaman utama aplikasi jika ada
              },
            ),
            ListTile(
              leading: Icon(Icons.add),
              title: Text('Tambah Properti'),
              onTap: () {
                Navigator.pop(context);
                _navigateToAddProperty();
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: Text('Keluar'),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginPage(),
                    ));
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: _properties.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10.0),
            child: Padding(
              padding: EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    _properties[index].judul,
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5.0),
                  Text(_properties[index].deskripsi),
                  SizedBox(height: 5.0),
                  Text(
                    'Rp ${_properties[index].harga.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 5.0),
                  Text(
                    'Alamat: ${_properties[index].alamat}',
                    style: TextStyle(
                      fontSize: 14.0,
                    ),
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () async {
                          Property? updatedProperty = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditPropertyView(
                                  property: _properties[index]),
                            ),
                          );
                          if (updatedProperty != null) {
                            setState(() {
                              _properties[index] = updatedProperty;
                            });
                          }
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Hapus Properti'),
                              content: Text(
                                  'Anda yakin ingin menghapus properti ini?'),
                              actions: <Widget>[
                                TextButton(
                                  child: Text('Batal'),
                                  onPressed: () => Navigator.pop(context),
                                ),
                                TextButton(
                                  child: Text('Hapus'),
                                  onPressed: () async {
                                    await _deleteProperty(
                                        _properties[index].id);
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
