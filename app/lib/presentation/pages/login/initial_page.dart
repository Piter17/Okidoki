import 'package:auto_route/auto_route.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/auth/register_options.dart';

@RoutePage()
class const AuthPage({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registerOptions = ref.watch(registerOptionsProvider);
    return Scaffold(
      body: BackgroundPage(
        drawLogo: true,
        logoOutsideContainer: false,
        isLoading: false,
        child: registerOptions.when(
          data: (_) => AutoRouter(),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => const _ErrorScreen(),
        ),
      ),
    );
  }
}

class const _ErrorScreen() extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registerOptions = ref.watch(registerOptionsProvider);
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .center,
      spacing: 16,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.errorContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.cloud_off_rounded,
            color: Theme.of(context).colorScheme.onErrorContainer,
          ),
        ),
        Text(
          context.s.auth_register_options_error,
          style: context.fonts.subtitle1,
          textAlign: .center,
        ),
        Text(
          context.s.auth_register_options_error_help,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          textAlign: .center,
        ),
        SizedBox(
          width: .infinity,
          child: Button.icon(
            onPressed: registerOptions.isLoading
                ? null
                : () => ref.invalidate(registerOptionsProvider),
            buttonType: ButtonType.primary,
            icon: const Icon(Icons.refresh_rounded),
            label: Text(context.s.generic_retry),
          ),
        ),
      ],
    );
  }
}
