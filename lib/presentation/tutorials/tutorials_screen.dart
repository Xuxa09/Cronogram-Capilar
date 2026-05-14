import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/tutorial_model.dart';
import 'tutorials_view_model.dart';
import 'widgets/tutorial_card.dart';
import '../tutorial_detail/tutorial_detail_screen.dart';

// === Tutorials Screen ===
class TutorialsScreen extends StatefulWidget {
  const TutorialsScreen({super.key});

  @override
  State<TutorialsScreen> createState() => _TutorialsScreenState();
}

class _TutorialsScreenState extends State<TutorialsScreen> {
  // === Lifecycle ===
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final localeCode = Localizations.localeOf(context).languageCode;
      context.read<TutorialsViewModel>().loadTutorials(localeCode);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // === Reload tutorials when locale changes ===
    final vm = context.read<TutorialsViewModel>();
    if (vm.hasLoadedOnce) {
      final localeCode = Localizations.localeOf(context).languageCode;
      vm.reload(localeCode);
    }
  }

  // === Navigation ===
  void _onTutorialTap(TutorialModel tutorial) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TutorialDetailScreen(tutorial: tutorial),
      ),
    );
  }

  // === Build ===
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: Text(l10n.tutorials),
        backgroundColor: context.colors.background,
        foregroundColor: context.colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Consumer<TutorialsViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.isLoading && !viewModel.hasLoadedOnce) {
            return _buildShimmerList();
          }

          if (viewModel.tutorials.isEmpty) {
            return _buildEmptyState(l10n);
          }

          return _buildTutorialList(viewModel.tutorials);
        },
      ),
    );
  }

  // === Widgets ===
  Widget _buildTutorialList(List<TutorialModel> tutorials) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.md,
      ),
      itemCount: tutorials.length,
      itemBuilder: (context, index) {
        final tutorial = tutorials[index];
        return _StaggeredFadeItem(
          index: index,
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: TutorialCard(
              tutorial: tutorial,
              onTap: () => _onTutorialTap(tutorial),
            ),
          ),
        );
      },
    );
  }

  Widget _buildShimmerList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.md,
      ),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Container(
            height: 88,
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.school_outlined, size: 64, color: context.colors.textTertiary),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.noTutorialsAvailable,
            style: TextStyle(
              color: context.colors.textSecondary,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

// === Staggered Fade Item ===
class _StaggeredFadeItem extends StatefulWidget {
  final int index;
  final Widget child;

  const _StaggeredFadeItem({
    required this.index,
    required this.child,
  });

  @override
  State<_StaggeredFadeItem> createState() => _StaggeredFadeItemState();
}

class _StaggeredFadeItemState extends State<_StaggeredFadeItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _opacity = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    Future.delayed(Duration(milliseconds: 80 * widget.index), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: widget.child,
      ),
    );
  }
}
