import 'package:final_project/controller/properti_controller.dart';
import 'package:flutter/material.dart';
import 'package:final_project/model/properti.dart';

class AddPropertyView extends StatefulWidget {
  @override
  _AddPropertyViewState createState() => _AddPropertyViewState();
}

class _AddPropertyViewState extends State<AddPropertyView> {
  PropertyController _controller = PropertyController();
  Property _property =
      Property(id: 0, judul: '', deskripsi: '', harga: 0.0, alamat: '');
  final TextEditingController _hargaController = TextEditingController();
  String? _hargaError;

  @override
  void dispose() {
    _hargaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tambah Properti'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(
              decoration: InputDecoration(labelText: 'Judul'),
              onChanged: (value) {
                setState(() {
                  _property.judul = value;
                });
              },
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Deskripsi'),
              onChanged: (value) {
                setState(() {
                  _property.deskripsi = value;
                });
              },
            ),
            TextField(
              decoration: InputDecoration(
                labelText: 'Harga',
                errorText: _hargaError,
              ),
              controller: _hargaController,
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {
                  try {
                    _property.harga = double.parse(value.replaceAll(',', ''));
                    _hargaError = null;
                  } catch (e) {
                    _hargaError = 'Harga tidak valid';
                  }
                });
              },
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Alamat'),
              onChanged: (value) {
                setState(() {
                  _property.alamat = value;
                });
              },
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: _hargaError == null
                  ? () async {
                      Property createdProperty =
                          await _controller.createProperty(_property);
                      Navigator.pop(context, createdProperty);
                    }
                  : null,
              child: Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
