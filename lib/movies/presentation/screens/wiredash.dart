import 'package:material_ui/material_ui.dart';
import 'package:wiredash/wiredash.dart';

/// Feedback overlay. Credentials come from --dart-define so they are not in git:
/// --dart-define=WIREDASH_PROJECT_ID=... --dart-define=WIREDASH_SECRET=...
class WiredashApp extends StatelessWidget {
  final Widget child;

  const WiredashApp({super.key, required this.child});

  static const _projectId = String.fromEnvironment('WIREDASH_PROJECT_ID',
      defaultValue: 'not-configured');
  static const _secret = String.fromEnvironment('WIREDASH_SECRET', defaultValue: 'not-configured');

  @override
  Widget build(BuildContext context) {
    return Wiredash(
      projectId: _projectId,
      secret: _secret,
      child: child,
    );
  }
}
