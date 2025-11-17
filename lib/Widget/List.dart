import 'package:flutter/material.dart';
import 'package:pertemuan6/Model/wisata.dart';
import 'package:pertemuan6/HalamanDetail.dart';

class TampilkanList extends StatelessWidget {
  const TampilkanList({super.key});

  @override
  Widget build(BuildContext context) {
    Wisata wisata = Wisata();

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: wisata.data.length,
      itemBuilder: (context, index) {
        var data = wisata.data[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 5,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          child: ListTile(
            contentPadding: const EdgeInsets.all(10),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(data['gambar']!, width: 70, fit: BoxFit.cover),
            ),
            title: Text(
              data['nama']!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.teal),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HalamanDetail(data: data),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
