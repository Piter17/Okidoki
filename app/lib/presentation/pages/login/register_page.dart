import 'package:auto_route/auto_route.dart';
import 'package:okidoki/forms/auth_forms.dart';
import 'package:okidoki/mutations/mutations.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';

@RoutePage()
class const RegisterPage({super.key, final String? guildInvitationCode})
    extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(
      registerFormProvider(guildInvitationCode: guildInvitationCode),
    );
    final mutation = useMemoized(AuthMutations.getRegister);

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
              context.s.auth_register_title,
              style: context.fonts.title2,
              textAlign: .center,
            ),
            Text(
              guildInvitationCode == null
                  ? context.s.auth_register_description
                  : context.s.auth_register_invite_description,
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
                formControlName: RegisterForm.profileName,
                decoration: InputDecoration(
                  labelText: context.s.profile_display_name,
                  prefixIcon: const Icon(Icons.badge_outlined),
                ),
              ),
              if (form.requireValue is FullRegisterForm) ...[
                ReactiveTextField(
                  formControlName: FullRegisterForm.email,
                  decoration: InputDecoration(
                    labelText: context.s.generic_email,
                    prefixIcon: const Icon(Icons.alternate_email_rounded),
                  ),
                ),
                ReactiveTextField(
                  formControlName: FullRegisterForm.password,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: context.s.generic_password,
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                  ),
                ),
              ],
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
                      : const Icon(Icons.person_add_alt_1_rounded),
                  label: Text(context.s.generic_register),
                ),
              ),
            ],
          ),
        ),
        Align(
          child: Button(
            onPressed: () => context.router.navigate(LoginRoute()),
            buttonType: ButtonType.text,
            child: Text(context.s.auth_existing_account),
          ),
        ),
      ],
    );
  }
}
