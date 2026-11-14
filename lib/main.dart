import 'package:flutter/material.dart';
 
void main() => runApp(const MyApp());
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'F5_241A010179', // TODO: thay bằng MSSV của bạn
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0468D7)),
      ),
      home: const HomePage(),
    );
  }
}
 
// ===================================================================
// MODEL – tách dữ liệu ra khỏi giao diện
// ===================================================================
class SanPham {
  final String ten;
  final String moTa;
  final int gia; // đồng
  final String anh; // đường dẫn asset
 
  const SanPham({
    required this.ten,
    required this.moTa,
    required this.gia,
    required this.anh,
  });
}
 
/// "Cơ sở dữ liệu" tạm thời. Ở các lab sau sẽ thay bằng API hoặc SQLite.
final List<SanPham> duLieuMau = [
const SanPham(
      ten: 'Áo choàng thần ra',
      moTa: 'Mặc là ra',
      gia: 120000,
      anh: 'assets/images/aochoangthanra.jpg'),
  const SanPham(
      ten: 'Chùy băng sương',
      moTa: 'làm bằng đá 100%, nặng nhưng phải bảo quản trong tủ lạnh',
      gia: 19006272,
      anh: 'assets/images/chuybangsuong.jpg'),
  const SanPham(
      ten: 'Diệt thần cung',
      moTa: 'Cung của thần mặt đất từng bắn rơi 36,67 mặt trời',
      gia: 32767,
      anh: 'assets/images/dietthncung.jpg'),
  const SanPham(
      ten: 'Giáp thông khổ',
      moTa: 'Mặc Vào Tự Khổ',
      gia: 255000,
      anh: 'assets/images/giapthongkho.jpg'),
  const SanPham(
      ten: 'Gươm tận thế',
      moTa: 'Sử Dụng Gây Tận Thế Cho Thế Giới',
      gia: 300000000000,
      anh: 'assets/images/guomtanthe.jpg'),
  const SanPham(
      ten: 'Gươm Muriel',
      moTa: 'Mượn của Murad',
      gia: 290000,
      anh: 'assets/images/guomuriel.jpg'),
  const SanPham(
      ten: 'Hercule thịnh nộ',
      moTa: 'Trang bị sẽ hóa thú',
      gia: 270000,
      anh: 'assets/images/herculethinhno.jpg'),
  const SanPham(
      ten: 'Nanh Fenrir',
      moTa: 'Kiếm được làm từ nanh vuốt của chó cỏ tên Fenrir',
      gia: 4840000,
      anh: 'assets/images/nanhfenrir.jpg'),
  const SanPham(
      ten: 'Ngọc đại pháp sư',
      moTa: 'Trang bị vào tăng cảm giác thành tựu',
      gia: 20000000,
      anh: 'assets/images/ngocdaiphapsu.jpg'),
  const SanPham(
      ten: 'Phù chú trường sinh',
      moTa: 'Máu như trâu, khi mặc có thể bẻ gãy sừng trâu',
      gia: 9999999999,
      anh: 'assets/images/phuchutruongsinh.jpg'),
  const SanPham(
      ten: 'Thế ước Carano',
      moTa: 'Mặc vào ước, điều ước của bạn không thành hiệu lực',
      gia: 190000,
      anh: 'assets/images/theuoccarano.jpg'),
  const SanPham(
      ten: 'Trượng hỗn mang',
      moTa: 'Cầm lên bị hỗn mang đi',
      gia: 340000,
      anh: 'assets/images/truonghonmang.jpg'),
];
 
/// Định dạng 180000 → "180.000 đ" (không cần thư viện ngoài).
String dinhDangGia(int gia) {
  final s = gia.toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return '${buf.toString()} đ';
}
 
// ===================================================================
// KHUNG CHÍNH – 2 tab
// ===================================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});
 
  @override
  State<HomePage> createState() => _HomePageState();
}
 
class _HomePageState extends State<HomePage> {
  int _tab = 0;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_tab == 0 ? 'Danh sách sản phẩm' : 'Album ảnh')),
      body: _tab == 0 ? const ProductListTab() : const AlbumTab(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Danh sách'),
          NavigationDestination(icon: Icon(Icons.grid_view), label: 'Lưới'),
        ],
      ),
    );
  }
}
 
// ===================================================================
// TAB 1 – ListView.builder + Card + Dismissible
// ===================================================================
class ProductListTab extends StatefulWidget {
  const ProductListTab({super.key});
 
  @override
  State<ProductListTab> createState() => _ProductListTabState();
}
 
class _ProductListTabState extends State<ProductListTab> {
  // Tạo bản sao để có thể thêm/xóa mà không đụng vào dữ liệu gốc
  final List<SanPham> _ds = List.of(duLieuMau);
  int _dem = 0;
 
  void _them() {
    setState(() {
      _dem++;
      _ds.insert(
        0,
        SanPham(
          ten: 'Sản phẩm mới $_dem',
          moTa: 'Vừa được thêm lúc ${TimeOfDay.now().format(context)}',
          gia: 50000 * _dem,
          anh: 'assets/images/p1.jpg',
        ),
      );
    });
  }
 
  @override
  Widget build(BuildContext context) {
    if (_ds.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Danh sách trống'),
            TextButton(onPressed: _them, child: const Text('Thêm sản phẩm')),
          ],
        ),
      );
    }
 
    return Scaffold(
      // ListView.builder chỉ dựng những item đang nhìn thấy (lazy),
      // giống cách RecyclerView tái sử dụng ViewHolder bên Android.
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _ds.length,
        itemBuilder: (context, index) {
          final sp = _ds[index];
          return Dismissible(
            // key PHẢI duy nhất và ổn định, nếu không Flutter sẽ xóa nhầm dòng
            key: ValueKey('${sp.ten}_$index'),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              color: Colors.red,
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) {
              setState(() => _ds.removeAt(index));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Đã xóa ${sp.ten}')),
              );
            },
            child: Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                leading: AnhSanPham(duongDan: sp.anh, kichThuoc: 56),
                title: Text(sp.ten,
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text(sp.moTa,
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                trailing: Text(
                  dinhDangGia(sp.gia),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Bạn chọn: ${sp.ten}')),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton:
          FloatingActionButton(onPressed: _them, child: const Icon(Icons.add)),
    );
  }
}
 
// ===================================================================
// TAB 2 – GridView.builder
// ===================================================================
class AlbumTab extends StatelessWidget {
  const AlbumTab({super.key});
 
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      // Số cột cố định. Muốn tự co giãn theo bề ngang màn hình thì dùng
      // SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 180).
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.78, // rộng / cao — sai số này là nguyên nhân tràn ô
      ),
      itemCount: duLieuMau.length,
      itemBuilder: (context, index) {
        final sp = duLieuMau[index];
        return Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: AnhSanPham(duongDan: sp.anh)),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(sp.ten,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(dinhDangGia(sp.gia),
                        style: const TextStyle(color: Colors.blueGrey)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
 
// ===================================================================
// Widget ảnh dùng chung
// ===================================================================
class AnhSanPham extends StatelessWidget {
  final String duongDan;
  final double? kichThuoc;
 
  const AnhSanPham({super.key, required this.duongDan, this.kichThuoc});
 
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      duongDan,
      width: kichThuoc,
      height: kichThuoc,
      fit: BoxFit.cover,
      // Nếu chưa chép ảnh vào assets, app vẫn chạy và hiện ô xám thay vì đỏ lòm
      errorBuilder: (context, error, stackTrace) => Container(
        width: kichThuoc,
        height: kichThuoc,
        color: Colors.grey.shade300,
        child: const Icon(Icons.image_not_supported, color: Colors.grey),
      ),
    );
  }
}
