import 'package:event_planning_app/core/imports.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: 16,left: 16,right: 16),
              sliver: SliverToBoxAdapter(child: CustomTextFormField(controller: _controller,icon: AppImages.search,text: AppLocalizations.of(context)!.search_for_event,textColor: AppColors.purpleColor,))),
            const SliverToBoxAdapter()
          ],
        ),
      ),
    );
  }
}