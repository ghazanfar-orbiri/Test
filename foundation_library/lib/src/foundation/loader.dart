import 'package:foundation_library/foundation_library.dart';

class IsLoading extends StatelessWidget {
  const IsLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
          child: CircularProgressIndicator(
        color: theme.primaryColor,
      )),
    );
  }
}
