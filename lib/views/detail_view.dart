import 'package:dummy_game/models/game.dart';
import 'package:flutter/material.dart';

class DetailView extends StatelessWidget {
  final GameModel game;
  const DetailView({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    final priceText = game.isOnSale && game.salePrice != null
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "\$${game.price.toStringAsFixed(2)}",
                style: TextStyle(
                  color: Colors.white54,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "\$${game.salePrice!.toStringAsFixed(2)}",
                style: TextStyle(
                  color: Colors.lightBlueAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
        : Text(
            "\$${game.price.toStringAsFixed(2)}",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          );

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        elevation: 0,
        title: Text(game.title, style: TextStyle(fontSize: 16)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: 'poster-${game.id}',
              child: Image.asset(
                game.posterPath,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 220,
                  color: const Color.fromARGB(255, 121, 121, 121),
                  child: Center(child: Icon(Icons.image, size: 56)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          game.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 18),
                              SizedBox(width: 6),
                              Text(
                                game.rating?.toStringAsFixed(1) ?? '-',
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          priceText,
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 14),
                  Text(
                    "Deskripsi",
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    game.description,
                    style: TextStyle(color: Colors.white60),
                  ),
                  SizedBox(height: 18),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(194, 255, 255, 255),
                      minimumSize: Size.fromHeight(48),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Terima kasih! Pembelian simulasi berhasil untuk "${game.title}".',
                          ),
                        ),
                      );
                    },
                    child: Text('Beli Sekarang'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
