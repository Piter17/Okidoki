import 'package:auto_route/auto_route.dart';
import 'package:okidoki/forms/forms.dart';
import 'package:okidoki/mutations/mutations.dart';
import 'package:okidoki/presentation/presentation.dart'
    hide ValueListenableBuilder;
import 'package:okidoki/providers/providers.dart';

@RoutePage()
class const LoginPage({super.key}) extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(loginFormProvider);
    final mutation = useMemoized(AuthMutations.getLogin);

    mutation.showPopupOnError(context, ref);
    final isBusy = ref.watch(mutation) is MutationPending;

    if (form.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    Future send() => mutation.run(
      ref,
      form.requireValue.getMutation(),
    );

    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      spacing: 20,
      children: [
        Column(
          spacing: 6,
          children: [
            Text(
              context.s.auth_login_title,
              style: context.fonts.title2,
              textAlign: .center,
            ),
            Text(
              context.s.auth_login_description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: .center,
            ),
          ],
        ),
        ReactiveForm(
          formGroup: form.requireValue,
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: context.values.spacingS,
            children: [
              ReactiveTextField(
                formControlName: LoginForm.email,
                decoration: InputDecoration(
                  labelText: context.s.generic_email,
                  prefixIcon: const Icon(Icons.alternate_email_rounded),
                ),
              ),
              ReactiveTextField(
                formControlName: LoginForm.password,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: context.s.generic_password,
                  prefixIcon: const Icon(Icons.lock_outline_rounded),
                ),
                onSubmitted: (_) => send(),
              ),
              const SizedBox(height: 8),
              ReactiveFormConsumer(
                builder: (_, formGroup, child) => Button.icon(
                  onPressed: formGroup.valid && !isBusy ? send : null,
                  buttonType: ButtonType.primary,
                  icon: isBusy
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.login_rounded),
                  label: Text(context.s.generic_login),
                ),
              ),
            ],
          ),
        ),
        Button(
          onPressed: () => context.router.push(RegisterRoute()),
          buttonType: ButtonType.text,
          child: Text(context.s.auth_no_account),
        ),
      ],
    );
  }
}
