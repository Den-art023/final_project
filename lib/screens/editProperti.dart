import 'package:final_project/controller/properti_controller.dart';
import 'package:flutter/material.dart';
import 'package:final_project/model/properti.dart';

class EditPropertyView extends StatefulWidget {
  final Property property;

  EditPropertyView({required this.property});

  @override
  _EditPropertyViewState createState() => _EditPropertyViewState();
}

class _EditPropertyViewState extends State<EditPropertyView> {
  PropertyController _controller = PropertyController();
  late Property _property;

  @override
  void initState() {
    super.initState();
    _property = widget.property;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Properti'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(
              decoration: InputDecoration(labelText: 'Judul'),
              controller: TextEditingController(text: _property.judul),
              onChanged: (value) {
                setState(() {
                  _property.judul = value;
                });
              },
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Deskripsi'),
              controller: TextEditingController(text: _property.deskripsi),
              onChanged: (value) {
                setState(() {
                  _property.deskripsi = value;
                });
              },
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Harga'),
              controller:
                  TextEditingController(text: _property.harga.toString()),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {
                  _property.harga = double.parse(value);
                });
              },
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Alamat'),
              controller: TextEditingController(text: _property.alamat),
              onChanged: (value) {
                setState(() {
                  _property.alamat = value;
                });
              },
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () async {
                Property updatedProperty =
                    await _controller.updateProperty(_property.id, _property);
                Navigator.pop(context, updatedProperty);
              },
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
