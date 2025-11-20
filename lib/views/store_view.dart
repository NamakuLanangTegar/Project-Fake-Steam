import 'package:carousel_slider/carousel_slider.dart';
import 'package:dummy_game/controllers/game_controller.dart';
import 'package:dummy_game/models/game.dart';
import 'package:dummy_game/views/detail_view.dart';
import 'package:dummy_game/views/profile_view.dart';
import 'package:dummy_game/widgets/card.dart';
import 'package:flutter/material.dart';
import 'package:dummy_game/controllers/carousel_controller.dart';

class StoreView extends StatefulWidget {
  const StoreView({super.key});

  @override
  State<StoreView> createState() => _StoreViewState();
}

class _StoreViewState extends State<StoreView> {
  final CarouselControllerX carousel = CarouselControllerX();
  final GameController controller = GameController();
  List<GameModel> games = [];

  @override
  void initState() {
    super.initState();
    games = controller.games;
  }

  void refresh() {
    setState(() {
      games = controller.games;
    });
  }

  void showAddEditModal({GameModel? editing}) {
    final formKey = GlobalKey<FormState>();
    final title = TextEditingController(text: editing?.title ?? '');
    final desc = TextEditingController(text: editing?.description ?? '');
    final rating = TextEditingController(
      text: editing?.rating?.toString() ?? '',
    );
    final price = TextEditingController(text: (editing?.price ?? 0).toString());
    final poster = TextEditingController(text: editing?.posterPath ?? '');
    final isOnSale = ValueNotifier<bool>(editing?.isOnSale ?? false);
    final salePrice = TextEditingController(
      text: editing?.salePrice?.toString() ?? '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Color.fromARGB(255, 0, 0, 0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 40, height: 4, color: Colors.white24),
                  SizedBox(height: 12),
                  Text(
                    editing == null ? 'Tambah Game' : 'Edit Game',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: title,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Judul',
                      labelStyle: TextStyle(color: Colors.white54),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white24),
                      ),
                    ),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Harus diisi' : null,
                  ),
                  TextFormField(
                    controller: desc,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Deskripsi singkat',
                      labelStyle: TextStyle(color: Colors.white54),
                    ),
                    maxLines: 2,
                  ),
                  TextFormField(
                    controller: poster,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Path poster (assets/...)',
                      labelStyle: TextStyle(color: Colors.white54),
                    ),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Harus diisi' : null,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: rating,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Rating',
                            labelStyle: TextStyle(color: Colors.white54),
                          ),
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: price,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Harga',
                            labelStyle: TextStyle(color: Colors.white54),
                          ),
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Harus diisi' : null,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  ValueListenableBuilder<bool>(
                    valueListenable: isOnSale,
                    builder: (_, val, __) {
                      return Row(
                        children: [
                          Checkbox(
                            value: val,
                            onChanged: (v) {
                              isOnSale.value = v ?? false;
                            },
                          ),
                          Text(
                            'Sale?',
                            style: TextStyle(color: Colors.white70),
                          ),
                          if (val) ...[
                            SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                controller: salePrice,
                                style: TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  labelText: 'Harga sale',
                                  labelStyle: TextStyle(color: Colors.white54),
                                ),
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                    ),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        final g = GameModel(
                          id: editing?.id ?? 0,
                          title: title.text,
                          description: desc.text,
                          rating: double.tryParse(rating.text),
                          price: double.tryParse(price.text) ?? 0.0,
                          posterPath: poster.text,
                          isOnSale: isOnSale.value,
                          salePrice: isOnSale.value
                              ? double.tryParse(salePrice.text)
                              : null,
                        );
                        if (editing == null) {
                          controller.addGame(g);
                        } else {
                          controller.updateGame(editing.id, g);
                        }
                        refresh();
                        Navigator.pop(ctx);
                      }
                    },
                    child: Text(editing == null ? 'Tambah' : 'Simpan'),
                  ),
                  SizedBox(height: 8),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void confirmDelete(GameModel g) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Color.fromARGB(255, 0, 0, 0),
        title: Text('Hapus Game?', style: TextStyle(color: Colors.white)),
        content: Text(
          'Yakin ingin menghapus "${g.title}"?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Batal')),
          TextButton(
            onPressed: () {
              controller.deleteGame(g.id);
              refresh();
              Navigator.pop(ctx);
            },
            child: Text('Hapus', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = MediaQuery.of(context).size.width > 900
        ? 4
        : (MediaQuery.of(context).size.width > 600 ? 3 : 2);

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 0, 0, 0),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 0, 0, 0),
        elevation: 0,
        title: Row(
          children: [
            Text(
              'UAP STORE HOMEPAGE',
              style: TextStyle(
                color: const Color.fromARGB(224, 255, 255, 255),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 6),
          ],
        ),
      ),
      body: Padding(
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
  child: Column(
    children: [
      CarouselSlider(
  options: CarouselOptions(
    height: 120,
    viewportFraction: 0.55,
    enableInfiniteScroll: false,
    autoPlay: false,
  ),
  items: carousel.promoImages.map((path) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          path,
          fit: BoxFit.cover,
          width: double.infinity,
        ),
      ),
    );
  }).toList(),
),


      SizedBox(height: 16),

      Expanded(
        child: GridView.builder(
          itemCount: games.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.90,
          ),
          itemBuilder: (context, i) {
            final g = games[i];
            return GameCard(
              game: g,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailView(game: g)),
                );
              },
              onEdit: () => showAddEditModal(editing: g),
              onDelete: () => confirmDelete(g),
            );
          },
        ),
      ),
    ],
  ),
),

      floatingActionButton: FloatingActionButton(
        onPressed: () => showAddEditModal(),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        child: Icon(Icons.add),
      ),
            bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProfileView(),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront),
            label: "Store",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
