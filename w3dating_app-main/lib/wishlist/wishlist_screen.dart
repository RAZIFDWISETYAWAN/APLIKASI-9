import 'package:flutter/material.dart';
import 'package:w3dating_app/models/liked_user.dart';
import 'package:w3dating_app/template/bottom_navigation.dart';
import 'package:w3dating_app/controllers/liked_you_controller.dart';

class WishlistScreen extends StatefulWidget {
	const WishlistScreen({Key? key}) : super(key: key);

	@override
	State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
	String _filter = 'all'; // all | likes | super
	final _controller = LikedYouController.instance;

	@override
	void initState() {
		super.initState();
		_controller.addListener(_onControllerUpdate);
		// Load data pertama kali
		_controller.refresh();
	}

	@override
	void dispose() {
		_controller.removeListener(_onControllerUpdate);
		super.dispose();
	}

	void _onControllerUpdate() {
		if (mounted) setState(() {});
	}

	Future<void> _refresh() async {
		await _controller.refresh();
	}

	Future<void> _deleteLike(LikedUser user) async {
		final confirmed = await showDialog<bool>(
			context: context,
			builder: (ctx) => AlertDialog(
				backgroundColor: const Color(0xFF1A1A2E),
				title: const Text('Remove Like?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
				content: Text(
					'Are you sure you want to remove ${user.name} from your likes?',
					style: const TextStyle(color: Colors.white70),
				),
				actions: [
					TextButton(
						onPressed: () => Navigator.pop(ctx, false),
						child: const Text('Cancel', style: TextStyle(color: Colors.blue)),
					),
					TextButton(
						onPressed: () => Navigator.pop(ctx, true),
						child: const Text('Remove', style: TextStyle(color: Colors.red)),
					),
				],
			),
		);

		if (confirmed != true) return;

		if (user.likeId == null) {
			if (mounted) {
				ScaffoldMessenger.of(context).showSnackBar(
					const SnackBar(
						content: Text('Cannot delete: like ID not found'),
						backgroundColor: Colors.red,
					),
				);
			}
			return;
		}

		final success = await _controller.deleteLike(user.likeId!);

		if (mounted) {
			ScaffoldMessenger.of(context).showSnackBar(
				SnackBar(
					content: Text(success ? '${user.name} removed' : 'Failed to remove like'),
					backgroundColor: success ? Colors.grey.shade800 : Colors.red,
				),
			);
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: Theme.of(context).scaffoldBackgroundColor,
			appBar: AppBar(
				backgroundColor: Colors.transparent,
				elevation: 0,
				leading: IconButton(
					icon: const Icon(Icons.arrow_back_ios),
					onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
				),
				centerTitle: false,
				title: const Text('Liked you', style: TextStyle(fontWeight: FontWeight.bold)),
				actions: [
					IconButton(
						onPressed: () => Navigator.pushNamed(context, '/profile/filter'),
						icon: const Icon(Icons.filter_list),
					),
				],
			),
			body: Column(
				children: [
					Padding(
						padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
						child: Row(
							mainAxisAlignment: MainAxisAlignment.center,
							children: [
								ChoiceChip(
									label: const Text('All'),
									selected: _filter == 'all',
									onSelected: (_) => setState(() => _filter = 'all'),
								),
								const SizedBox(width: 8),
								ChoiceChip(
									label: const Text('Likes'),
									selected: _filter == 'likes',
									onSelected: (_) => setState(() => _filter = 'likes'),
								),
								const SizedBox(width: 8),
								ChoiceChip(
									label: const Text('Super Likes'),
									selected: _filter == 'super',
									onSelected: (_) => setState(() => _filter = 'super'),
								),
							],
						),
					),
					Expanded(
						child: Builder(
							builder: (context) {
								if (_controller.isLoading) {
									return const Center(
										child: CircularProgressIndicator(
											valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF3F80)),
										),
									);
								}

								if (_controller.error != null) {
									return Center(
										child: Column(
											mainAxisSize: MainAxisSize.min,
											children: [
												const Text('Failed to load likes', style: TextStyle(color: Colors.white70)),
												const SizedBox(height: 12),
												ElevatedButton(onPressed: _refresh, child: const Text('Retry')),
											],
										),
									);
								}

								final items = _controller.getByType(_filter);

								if (items.isEmpty) {
									return RefreshIndicator(
										onRefresh: _refresh,
										color: const Color(0xFFFF3F80),
										child: ListView(
											physics: const AlwaysScrollableScrollPhysics(),
											children: const [
												SizedBox(height: 120),
												Center(child: Text('No likes yet', style: TextStyle(color: Colors.white70))),
											],
										),
									);
								}

								return RefreshIndicator(
									onRefresh: _refresh,
									color: const Color(0xFFFF3F80),
									child: GridView.builder(
										physics: const AlwaysScrollableScrollPhysics(),
										padding: const EdgeInsets.all(12),
										gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
											crossAxisCount: 2,
											childAspectRatio: 0.78,
											crossAxisSpacing: 12,
											mainAxisSpacing: 12,
										),
										itemCount: items.length,
										itemBuilder: (ctx, idx) {
											final user = items[idx];
											final isSuper = user.isSuperLike;
											final badgeColor = isSuper ? Colors.blue : Colors.pink;
											final badgeIcon = isSuper ? Icons.star : Icons.favorite;
											final badgeText = isSuper ? 'Super Like' : 'Like';

											return Material(
												elevation: 3,
												color: Colors.transparent,
												shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
												clipBehavior: Clip.antiAlias,
												child: InkWell(
													onTap: () {},
													onLongPress: () => _deleteLike(user),
													child: Stack(
														fit: StackFit.expand,
														children: [
															if (user.photo != null && user.photo!.isNotEmpty)
																Image.network(
																	user.photo!,
																	fit: BoxFit.cover,
																	errorBuilder: (c, e, st) => Container(
																		color: const Color(0xFF0E1222),
																		child: const Center(child: Icon(Icons.broken_image, color: Colors.white54)),
																	),
																)
															else
																Container(
																	color: const Color(0xFF0E1222),
																	child: const Center(child: Icon(Icons.person_outline, color: Colors.white54, size: 64)),
																),
															Container(
																decoration: BoxDecoration(
																	gradient: LinearGradient(
																		colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
																		begin: Alignment.topCenter,
																		end: Alignment.bottomCenter,
																	),
																),
															),
															Positioned(
																top: 8,
																left: 8,
																child: GestureDetector(
																	onTap: () => _deleteLike(user),
																	child: Container(
																		padding: const EdgeInsets.all(6),
																		decoration: BoxDecoration(
																			color: Colors.red.withOpacity(0.85),
																			shape: BoxShape.circle,
																			boxShadow: [
																				BoxShadow(color: Colors.red.withOpacity(0.4), blurRadius: 6),
																			],
																		),
																		child: const Icon(Icons.close, color: Colors.white, size: 16),
																	),
																),
															),
															Positioned(
																top: 10,
																right: 10,
																child: Container(
																	padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
																	decoration: BoxDecoration(
																		color: badgeColor.withOpacity(0.9),
																		borderRadius: BorderRadius.circular(12),
																		boxShadow: [
																			BoxShadow(color: badgeColor.withOpacity(0.4), blurRadius: 8),
																		],
																	),
																	child: Row(
																		mainAxisSize: MainAxisSize.min,
																		children: [
																			Icon(badgeIcon, color: Colors.white, size: 14),
																			const SizedBox(width: 4),
																			Text(badgeText, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
																		],
																	),
																),
															),
															Padding(
																padding: const EdgeInsets.all(12.0),
																child: Column(
																	mainAxisAlignment: MainAxisAlignment.end,
																	crossAxisAlignment: CrossAxisAlignment.start,
																	children: [
																		Text(
																			user.name,
																			style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
																		),
																		const SizedBox(height: 6),
																		Text(
																			badgeText,
																			style: const TextStyle(color: Colors.white70, fontSize: 13),
																		),
																	],
																),
															),
														],
													),
												),
											);
										},
									),
								);
							},
						),
					),
				],
			),
			bottomNavigationBar: const AppBottomNavigation(currentIndex: 2),
		);
	}
}