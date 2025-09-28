import "package:event_planning_app/core/imports.dart";

extension ContextEx on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;
  // while using ==> context.height
  AppLocalizations get text => AppLocalizations.of(this)!;
  // arguments helper
  T getArguments<T>() {
    final args = ModalRoute.of(this)!.settings.arguments;
    return args as T;
  }

  //Navigation helper
  void pushNamed(
    String page,
  ) {
    Navigator.pushNamed(this, page);
  }

  void pushReplacementNamed(String page) {
    Navigator.pushReplacementNamed(this, page);
  }

  //SnakerBar helper
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.redColor : Colors.green));
  }

  //CircularIndicator helper
  void showLoading() {
    showDialog(
      // barrierDismissible: false, // لمنع المستخدم من إغلاقها بالنقر خارجها
      context: this,
      builder: (context) {
        return const Center(
          child: CircularProgressIndicator(
            color: AppColors.purpleColor,
          ),
        );
      },
    );
  }

  void hideLoading() {
    Navigator.pop(this);
  }
}
