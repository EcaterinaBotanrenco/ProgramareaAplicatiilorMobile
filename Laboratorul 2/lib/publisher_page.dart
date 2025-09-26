import 'package:flutter/material.dart';

/// *** Aceleași căi ca în Home pentru consistență ***
const String kImgForbesLogo = 'lib/img/photo_2025-09-22_17-32-04.jpg';
const String kImgFundingPost = 'lib/img/photo_2025-09-22_17-32-14.jpg';

/// Rută numită pentru Navigator
class PublisherPage extends StatelessWidget {
  static const String route = '/publisher';

  const PublisherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar cu back + meniu (ca în machetă)
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('forbesnews'),
        centerTitle: false,
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          // Logo mare stânga
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(kImgForbesLogo, width: 90, height: 90, fit: BoxFit.cover),
              ),
              const SizedBox(width: 16),
              // Statistici + buton Follow
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: const [
                        _StatBox(value: '6.8k', label: 'News'),
                        SizedBox(width: 12),
                        _StatBox(value: '2.5k', label: 'Followers'),
                        SizedBox(width: 12),
                        _StatBox(value: '100', label: 'Following'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {},
                        child: const Text('Follow'),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 10),

          // Nume + bifa
          Row(
            children: const [
              Text('Forbes',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              SizedBox(width: 6),
              Icon(Icons.verified, color: Colors.lightBlue, size: 20),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Empowering your business journey with expert insights and influential perspectives.',
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 16),

          // "News by Forbes" + sortare + icon toggles
          Row(
            children: [
              Text('News by Forbes',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  )),
              const Spacer(),
              // Sortare "Newest"
              DropdownButton<String>(
                value: 'Newest',
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'Newest', child: Text('Newest')),
                  DropdownMenuItem(value: 'Popular', child: Text('Popular')),
                ],
                onChanged: (_) {},
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.grid_view_rounded, size: 20),
                tooltip: 'Grid',
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.view_list_rounded, size: 22),
                tooltip: 'List',
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Căsuța de căutare
          TextField(
            decoration: InputDecoration(
              hintText: 'Search “News”',
              prefixIcon: const Icon(Icons.search),
              border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 16),

          // O postare (card mare)
          _PublisherPostCard(
            logoPath: kImgForbesLogo,
            publisher: 'Forbes',
            date: 'Jun 11, 2023',
            title: 'Tech Startup Secures \$50 Million Funding for Expansion',
            chipText: 'Business',
            imagePath: kImgFundingPost,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

/// Mică cutie cu valoare + etichetă (6.8k / News etc.)
class _StatBox extends StatelessWidget {
  final String value;
  final String label;

  const _StatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

/// Cardul unei postări pe pagina publisherului
class _PublisherPostCard extends StatelessWidget {
  final String logoPath;
  final String publisher;
  final String date;
  final String title;
  final String chipText;
  final String imagePath;

  const _PublisherPostCard({
    required this.logoPath,
    required this.publisher,
    required this.date,
    required this.title,
    required this.chipText,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // rândul de sus: logo + nume + dată + meniu
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(logoPath, width: 32, height: 32, fit: BoxFit.cover),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(publisher,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14)),
                          const SizedBox(width: 4),
                          const Icon(Icons.verified,
                              size: 16, color: Colors.lightBlue),
                        ],
                      ),
                      Text(date,
                          style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert))
              ],
            ),
            const SizedBox(height: 12),

            Text(title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                )),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.lightBlue.shade50,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(chipText,
                  style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                      fontSize: 11)),
            ),
            const SizedBox(height: 12),

            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(imagePath, fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
