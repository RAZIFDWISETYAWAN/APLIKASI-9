import 'package:flutter/material.dart';
import 'package:w3dating_app/services/like_store.dart';

class ProfileDetail extends StatefulWidget {
  const ProfileDetail({Key? key}) : super(key: key);

  @override
  State<ProfileDetail> createState() => _ProfileDetailState();
}

class _ProfileDetailState extends State<ProfileDetail> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  LikeStatus _currentStatus = LikeStatus.none;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _updateStatus(LikeStatus newStatus) {
    if (_currentStatus == newStatus) {
      _currentStatus = LikeStatus.none;
    } else {
      _currentStatus = newStatus;
    }
    
    _animationController.forward(from: 0.0);
    setState(() {});
    
    // Show feedback
    String message = '';
    if (_currentStatus == LikeStatus.like) {
      message = 'You liked Chelsea';
    } else if (_currentStatus == LikeStatus.superLike) {
      message = 'You super liked Chelsea';
    }
    
    if (message.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.grey.shade800,
        ),
      );
    }
  }

  void _showDeleteConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text('Hapus dari Liked You?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text(
          'Apakah Anda yakin ingin menghapus profil ini?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal', style: TextStyle(color: Colors.blue)),
          ),
          TextButton(
            onPressed: () {
              LikeStore.instance.removeUser('Chelsea');
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profil dihapus dari Liked You'),
                  duration: Duration(seconds: 2),
                  backgroundColor: Color.fromARGB(255, 76, 76, 76),
                ),
              );
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final image = 'https://picsum.photos/600/900?random=42';
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
        title: const Text('Profile'),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 92),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Stack(
                      children: [
                        Image.network(
                          image,
                          width: double.infinity,
                          height: 420,
                          fit: BoxFit.cover,
                        ),
                        Container(
                          height: 420,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [Colors.transparent, Colors.black.withOpacity(0.6)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                          ),
                        ),
                        Positioned(
                          left: 18,
                          bottom: 18,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Chelsea, 21', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                              SizedBox(height: 6),
                              Text('5 miles away', style: TextStyle(color: Colors.white70)),
                            ],
                          ),
                        ),
                        // pink floating action on image
                        Positioned(
                          right: 18,
                          bottom: 18,
                          child: CircleAvatar(
                            radius: 22,
                            backgroundColor: const Color(0xFF4A2A4A),
                            child: Icon(Icons.star, color: Colors.pink.shade200),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Basic information', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text(
                        'Just moved back to jakarata after living at India for 10+ years. Di luar terliat cenger - center di dalam.',
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 16),

                      const Text('Interests', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _chipLabel(Icons.camera_alt, 'Photography'),
                          _chipLabel(Icons.music_note, 'Music'),
                          _chipLabel(Icons.school, 'Study'),
                          _chipLabel(Icons.movie, 'Movies'),
                          _chipLabel(Icons.camera, 'Instagram'),
                          _chipLabel(Icons.travel_explore, 'Travelling'),
                        ],
                      ),

                      const SizedBox(height: 18),
                      const Text('Languages', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Wrap(spacing: 8, children: const [
                        _LangChip('English'),
                        _LangChip('Spanish'),
                      ]),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // bottom action row
          Positioned(
            left: 0,
            right: 0,
            bottom: 12,
            child: SizedBox(
              height: 72,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _actionCircle(
                    icon: Icons.close,
                    bg: Colors.grey.shade800,
                    isActive: false,
                    onTap: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 12),
                  _actionCircle(
                    icon: Icons.delete,
                    bg: Colors.red.shade700,
                    isActive: false,
                    onTap: _showDeleteConfirmation,
                  ),
                  const SizedBox(width: 12),
                  ScaleTransition(
                    scale: Tween<double>(begin: 1.0, end: 1.2).animate(_animationController),
                    child: _actionCircle(
                      icon: Icons.star,
                      bg: _currentStatus == LikeStatus.superLike ? Colors.blue.shade400 : Colors.blue.shade700,
                      isActive: _currentStatus == LikeStatus.superLike,
                      onTap: () => _updateStatus(LikeStatus.superLike),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ScaleTransition(
                    scale: Tween<double>(begin: 1.0, end: 1.2).animate(_animationController),
                    child: _actionCircle(
                      icon: Icons.favorite,
                      bg: _currentStatus == LikeStatus.like ? Colors.pink.shade300 : Colors.pink.shade400,
                      isActive: _currentStatus == LikeStatus.like,
                      onTap: () => _updateStatus(LikeStatus.like),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chipLabel(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: const Color(0xFF222433), borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 14, color: Colors.white70), const SizedBox(width: 6), Text(label, style: const TextStyle(color: Colors.white70))],
      ),
    );
  }

  Widget _actionCircle({
    required IconData icon,
    required Color bg,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 28,
        backgroundColor: bg,
        child: Icon(
          icon,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  final String label;
  const _LangChip(this.label, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: const Color(0xFF222433), borderRadius: BorderRadius.circular(18)),
      child: Text(label, style: const TextStyle(color: Colors.white70)),
    );
  }
}


