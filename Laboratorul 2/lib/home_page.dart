// import 'package:flutter/material.dart';
// import 'publisher_page.dart';
//
// /// *** SCHIMBĂ aceste căi dacă numele imaginilor tale diferă ***
// /// Uită-te în folderul tău `lib/img/` și pune exact numele fișierelor.
// const String kImgTrendingLeft  = 'lib/img/photo_2025-09-22_17-31-57.jpg';
// const String kImgTrendingRight = 'lib/img/photo_2025-09-22_17-31-27.jpg';
// const String kImgForbesLogo    = 'lib/img/photo_2025-09-22_17-32-04.jpg'; // „F”
// const String kImgFundingPost   = 'lib/img/photo_2025-09-22_17-32-14.jpg';
//
// /// Pagina de Home (macheta din a doua poză)
// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // AppBar simplu; în machetă e statusbar, noi folosim un AppBar curat
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.menu),
//           onPressed: () {},
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.notifications_none),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: ListView(
//         padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
//         children: [
//           // Salutarea
//           Text(
//             'Welcome back, Tyler!',
//             style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             'Discover a world of news that matters to you',
//             style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//               color: Colors.grey[600],
//             ),
//           ),
//           const SizedBox(height: 20),
//
//           // Secțiunea "Trending news"
//           _SectionHeader(
//             title: 'Trending news',
//             actionText: 'See all',
//             onAction: () {},
//           ),
//           const SizedBox(height: 12),
//
//           // 2 carduri orizontale ca în machetă
//           Row(
//             children: const [
//               Expanded(
//                 child: _TrendingCard(
//                   tagText: 'Environment',
//                   title:
//                   'Global Summit on Climate Change: Historic Agreement Reached',
//                   source: 'BBC News',
//                   date: 'Jun 9, 2023',
//                   imagePath: kImgTrendingLeft,
//                 ),
//               ),
//               SizedBox(width: 12),
//               Expanded(
//                 child: _TrendingCard(
//                   tagText: 'Technology',
//                   title: 'Tech Giant unveils new AI-powered device',
//                   source: 'The NY Times',
//                   date: 'Jun 9, 2023',
//                   imagePath: kImgTrendingRight,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 24),
//
//           // Secțiunea "Recommendation"
//           const _SectionHeader(title: 'Recommendation'),
//           const SizedBox(height: 12),
//
//           // Cardul „Forbes” cu postarea din recomandări
//           _RecommendationCard(
//             logoPath: kImgForbesLogo,
//             publisher: 'Forbes',
//             verified: true,
//             date: 'Jun 11, 2023',
//             title: 'Tech Startup Secures \$50 Million\nFunding for Expansion',
//             chipText: 'Business',
//             postImagePath: kImgFundingPost,
//             onOpenPublisher: () {
//               // mergem la pagina publisherului
//               Navigator.pushNamed(context, PublisherPage.route);
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// /// Antet de secțiune (titlu + buton "See all")
// class _SectionHeader extends StatelessWidget {
//   final String title;
//   final String? actionText;
//   final VoidCallback? onAction;
//
//   const _SectionHeader({
//     required this.title,
//     this.actionText,
//     this.onAction,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Text(
//           title,
//           style: Theme.of(context).textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//         const Spacer(),
//         if (actionText != null)
//           TextButton(onPressed: onAction, child: Text(actionText!)),
//       ],
//     );
//   }
// }
//
// /// Card de trending cu imagine sus + info jos
// class _TrendingCard extends StatelessWidget {
//   final String imagePath;
//   final String tagText;
//   final String title;
//   final String source;
//   final String date;
//
//   const _TrendingCard({
//     required this.imagePath,
//     required this.tagText,
//     required this.title,
//     required this.source,
//     required this.date,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       clipBehavior: Clip.antiAlias,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // imaginea
//           AspectRatio(
//             aspectRatio: 16 / 10,
//             child: Stack(
//               fit: StackFit.expand,
//               children: [
//                 Image.asset(imagePath, fit: BoxFit.cover),
//                 // "chip" (etichetă) în colțul stânga-sus
//                 Positioned(
//                   left: 8,
//                   top: 8,
//                   child: Container(
//                     padding:
//                     const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: Colors.lightBlue.shade50,
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     child: Text(
//                       tagText,
//                       style: const TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.blue,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // textul
//           Padding(
//             padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(title,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.w700,
//                     )),
//                 const SizedBox(height: 12),
//                 Row(
//                   children: [
//                     const Icon(Icons.article_outlined, size: 16),
//                     const SizedBox(width: 6),
//                     Text(source,
//                         style: TextStyle(color: Colors.grey[600], fontSize: 12)),
//                     const Spacer(),
//                     const Icon(Icons.calendar_today_outlined, size: 14),
//                     const SizedBox(width: 6),
//                     Text(date,
//                         style: TextStyle(color: Colors.grey[600], fontSize: 12)),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// /// Cardul mare „Recommendation” (cu logo Forbes, buton Follow și postare)
// class _RecommendationCard extends StatelessWidget {
//   final String logoPath;
//   final String publisher;
//   final bool verified;
//   final String date;
//   final String title;
//   final String chipText;
//   final String postImagePath;
//   final VoidCallback onOpenPublisher;
//
//   const _RecommendationCard({
//     required this.logoPath,
//     required this.publisher,
//     required this.verified,
//     required this.date,
//     required this.title,
//     required this.chipText,
//     required this.postImagePath,
//     required this.onOpenPublisher,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // rândul de sus: logo + nume + data + buton Follow + meniul cu 3 puncte
//             Row(
//               children: [
//                 InkWell(
//                   onTap: onOpenPublisher,
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: Image.asset(logoPath, width: 32, height: 32, fit: BoxFit.cover),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: InkWell(
//                     onTap: onOpenPublisher,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Text(publisher,
//                                 style: const TextStyle(
//                                     fontWeight: FontWeight.w700, fontSize: 14)),
//                             if (verified) ...[
//                               const SizedBox(width: 4),
//                               const Icon(Icons.verified, size: 16, color: Colors.lightBlue),
//                             ]
//                           ],
//                         ),
//                         Text(date, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
//                       ],
//                     ),
//                   ),
//                 ),
//                 FilledButton.tonal(
//                   onPressed: () {},
//                   child: const Text('Follow'),
//                 ),
//                 const SizedBox(width: 6),
//                 IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert))
//               ],
//             ),
//             const SizedBox(height: 12),
//
//             Text(title,
//                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.w800,
//                 )),
//             const SizedBox(height: 8),
//
//             // mic "chip" de categorie (o etichetă)
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//               decoration: BoxDecoration(
//                 color: Colors.lightBlue.shade50,
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Text(chipText,
//                   style: const TextStyle(
//                       color: Colors.blue,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 11)),
//             ),
//             const SizedBox(height: 12),
//
//             // imaginea mare a postării
//             ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: AspectRatio(
//                 aspectRatio: 16 / 9,
//                 child: Image.asset(postImagePath, fit: BoxFit.cover),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'publisher_page.dart';

const String kImgTrendingLeft = 'lib/img/photo_2025-09-22_17-31-57.jpg';
const String kImgTrendingRight = 'lib/img/photo_2025-09-22_17-31-27.jpg';
const String kImgForbesLogo = 'lib/img/photo_2025-09-22_17-32-04.jpg';
const String kImgFundingPost = 'lib/img/photo_2025-09-22_17-32-14.jpg';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          // Salutul utilizatorului
          Text(
            'Welcome back, Tyler!',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
              fontSize: 28,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Discover a world of news that matters to you',
            style: TextStyle(color: Colors.grey[600], fontSize: 16),
          ),
          const SizedBox(height: 20),
          _SectionHeader(
            title: 'Trending news',
            actionText: 'See all',
            onAction: () {},
          ),
          const SizedBox(height: 12),
          _TrendingNewsRow(),
          const SizedBox(height: 24),
          const _SectionHeader(title: 'Recommendation'),
          const SizedBox(height: 12),
          _RecommendationCard(
            logoPath: kImgForbesLogo,
            publisher: 'Forbes',
            verified: true,
            date: 'Jun 11, 2023',
            title: 'Tech Startup Secures \$50 Million\nFunding for Expansion',
            chipText: 'Business',
            postImagePath: kImgFundingPost,
            onOpenPublisher: () {
              Navigator.pushNamed(context, PublisherPage.route);
            },
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onAction;

  const _SectionHeader({
    required this.title,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        const Spacer(),
        if (actionText != null)
          TextButton(
            onPressed: onAction,
            child: Text(
              actionText!,
              style: const TextStyle(color: Colors.blue),
            ),
          ),
      ],
    );
  }
}

class _TrendingNewsRow extends StatelessWidget {
  const _TrendingNewsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _TrendingCard(
            tagText: 'Environment',
            title: 'Global Summit on Climate Change: Historic Agreement Reached',
            source: 'BBC News',
            date: 'Jun 9, 2023',
            imagePath: kImgTrendingLeft,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _TrendingCard(
            tagText: 'Technology',
            title: 'Tech Giant unveils new AI-powered device',
            source: 'The NY Times',
            date: 'Jun 9, 2023',
            imagePath: kImgTrendingRight,
          ),
        ),
      ],
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final String imagePath;
  final String tagText;
  final String title;
  final String source;
  final String date;

  const _TrendingCard({
    required this.imagePath,
    required this.tagText,
    required this.title,
    required this.source,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(imagePath, fit: BoxFit.cover),
                Positioned(
                  left: 8,
                  top: 8,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.lightBlue.shade50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      tagText,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    )),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.article_outlined, size: 16),
                    const SizedBox(width: 6),
                    Text(source,
                        style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    const Spacer(),
                    const Icon(Icons.calendar_today_outlined, size: 14),
                    const SizedBox(width: 6),
                    Text(date,
                        style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  final String logoPath;
  final String publisher;
  final bool verified;
  final String date;
  final String title;
  final String chipText;
  final String postImagePath;
  final VoidCallback onOpenPublisher;

  const _RecommendationCard({
    required this.logoPath,
    required this.publisher,
    required this.verified,
    required this.date,
    required this.title,
    required this.chipText,
    required this.postImagePath,
    required this.onOpenPublisher,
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
            Row(
              children: [
                InkWell(
                  onTap: onOpenPublisher,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(logoPath, width: 32, height: 32, fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                    onTap: onOpenPublisher,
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
                ),
                FilledButton.tonal(
                  onPressed: () {},
                  child: const Text('Follow'),
                ),
                const SizedBox(width: 6),
                IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert))
              ],
            ),
            const SizedBox(height: 12),
            Text(title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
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
                child: Image.asset(postImagePath, fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


