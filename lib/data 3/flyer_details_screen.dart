import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/flyer_model.dart';
import '../utils/app_theme.dart';

class FlyerDetailsScreen extends StatefulWidget {
  final FlyerModel flyer;

  const FlyerDetailsScreen({super.key, required this.flyer});

  @override
  State<FlyerDetailsScreen> createState() => _FlyerDetailsScreenState();
}

class _FlyerDetailsScreenState extends State<FlyerDetailsScreen> {
  bool _isFollowing = false;
  bool _isSaved = false;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _isSaved = widget.flyer.isSaved;
  }

  @override
  Widget build(BuildContext context) {
    final flyer = widget.flyer;
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(flyer),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildStoreHeader(flyer),
                _buildStatsRow(flyer),
                _buildInfoSection(flyer),
                _buildMetaDetails(flyer),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomActions(flyer),
    );
  }

  Widget _buildSliverAppBar(FlyerModel flyer) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: Colors.white,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
              )
            ],
          ),
          child: const Icon(Icons.arrow_back, color: AppTheme.textDark, size: 20),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
              )
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.more_vert, size: 20, color: AppTheme.textDark),
            onPressed: () {},
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              flyer.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppTheme.bgColor,
                child: const Icon(Icons.image_outlined,
                    size: 60, color: AppTheme.textMuted),
              ),
            ),
            Positioned(
              bottom: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_currentImageIndex + 1}/5',
                  style: GoogleFonts.dmSans(
                      color: Colors.white, fontSize: 12),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  5,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(bottom: 12, right: 4),
                    width: _currentImageIndex == i ? 16 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _currentImageIndex == i
                          ? AppTheme.secondaryColor
                          : Colors.white.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreHeader(FlyerModel flyer) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppTheme.bgColor,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                flyer.storeLogoUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.storefront,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  flyer.storeName,
                  style: GoogleFonts.sora(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textDark,
                  ),
                ),
                Text(
                  '${flyer.distance} km away  •  Open until 9 PM',
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _isFollowing = !_isFollowing),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
              decoration: BoxDecoration(
                color: _isFollowing ? AppTheme.bgColor : AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppTheme.primaryColor,
                ),
              ),
              child: Text(
                _isFollowing ? 'Following' : 'Follow',
                style: GoogleFonts.dmSans(
                  color: _isFollowing
                      ? AppTheme.primaryColor
                      : Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(FlyerModel flyer) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        children: [
          const Icon(Icons.visibility_outlined,
              size: 16, color: AppTheme.textMuted),
          const SizedBox(width: 5),
          Text(
            '${_formatCount(flyer.viewCount)} views',
            style: GoogleFonts.dmSans(fontSize: 13, color: AppTheme.textMuted),
          ),
          const Spacer(),
          _actionButton(
            icon: Icons.share_outlined,
            label: 'Share',
            onTap: () {},
          ),
          const SizedBox(width: 16),
          _actionButton(
            icon: _isSaved ? Icons.bookmark : Icons.bookmark_outline,
            label: 'Save',
            onTap: () => setState(() => _isSaved = !_isSaved),
            isActive: _isSaved,
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            size: 20,
            color: isActive ? AppTheme.secondaryColor : AppTheme.textLight,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 11,
              color: isActive ? AppTheme.secondaryColor : AppTheme.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(FlyerModel flyer) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            flyer.title,
            style: GoogleFonts.sora(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppTheme.textDark,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            flyer.description,
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: AppTheme.textLight,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined,
                  size: 14, color: AppTheme.secondaryColor),
              const SizedBox(width: 6),
              Text(
                'Valid: ${flyer.validFrom} – ${flyer.validTo}',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  color: AppTheme.secondaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetaDetails(FlyerModel flyer) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          _metaRow('Offer Type', flyer.offerType),
          const Divider(height: 20, color: AppTheme.borderColor),
          _metaRow('Location', flyer.location),
          const Divider(height: 20, color: AppTheme.borderColor),
          _metaRow('Price', '₹${_fullPrice(flyer.price)}'),
        ],
      ),
    );
  }

  Widget _metaRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.dmSans(
              fontSize: 14, color: AppTheme.textMuted),
        ),
        Text(
          value,
          style: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.textDark,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomActions(FlyerModel flyer) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Maps...')),
                );
              },
              icon: const Icon(Icons.directions, size: 18),
              label: const Text('Get Directions'),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.borderColor),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Calling store...')),
                );
              },
              icon: const Icon(Icons.phone_outlined,
                  color: AppTheme.textDark, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  String _fullPrice(double price) {
    final formatted = price.toInt().toString();
    final result = StringBuffer();
    int count = 0;
    for (int i = formatted.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) result.write(',');
      result.write(formatted[i]);
      count++;
    }
    return result.toString().split('').reversed.join();
  }
}
