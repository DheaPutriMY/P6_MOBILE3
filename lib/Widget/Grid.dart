import 'package:flutter/material.dart';
import 'package:pertemuan6/Model/wisata.dart';
import 'package:pertemuan6/HalamanDetail.dart';

class TampilkanGrid extends StatelessWidget {
  const TampilkanGrid({super.key});

  @override
  Widget build(BuildContext context) {
    Wisata wisata = Wisata();

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE0F2F1), Color(0xFFFFFFFF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: wisata.data.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 👉 Ubah jadi 3 kolom
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.75, // rasio tinggi-lebar agar tidak gepeng
        ),
        itemBuilder: (context, index) {
          var data = wisata.data[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HalamanDetail(data: data),
                ),
              );
            },
            child: Card(
              elevation: 6,
              shadowColor: Colors.teal.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              clipBehavior: Clip.hardEdge,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Image.network(
                      data['gambar']!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: Colors.teal.withOpacity(0.1),
                    padding:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                    child: Text(
                      data['nama']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                        fontSize: 13,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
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
