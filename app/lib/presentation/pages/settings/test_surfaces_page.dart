import 'package:auto_route/auto_route.dart';
import 'package:okidoki/presentation/presentation.dart';

@RoutePage()
class TestSurfacesPage extends StatelessWidget {
  const TestSurfacesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseMainScreen(
      topBar: BaseTopBar(
        title: const Text('Test powierzchni'),
      ),
      body: SingleChildScrollView(
        padding: context.values.containerPaddingXL,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.values.spacing * 2,
          children: [
            Text(
              'Role powierzchni',
              style: context.fonts.title2,
            ),
            Text(
              'Każdy Surface przekazuje własny kontekst koloru do tekstu, '
              'ikon oraz zagnieżdżonych komponentów.',
              style: context.fonts.body,
            ),
            for (final role in SurfaceThemes.values)
              Surface(
                variant: role,
                padding: context.values.containerPaddingL,
                child: _SurfacePreview(role: role),
              ),
            Text(
              'Zagnieżdżenie powierzchni',
              style: context.fonts.title2,
            ),
            Surface(
              variant: .secondary,
              padding: context.values.containerPaddingL,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: context.values.spacing,
                children: [
                  const Text('Tekst na powierzchni secondary.'),
                  Surface(
                    variant: .popup,
                    padding: context.values.containerPadding,
                    child: Builder(
                      builder: (context) => Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: context.values.spacingS,
                        children: [
                          const Text(
                            'Powierzchnia popup z nowym kontekstem.',
                          ),
                          Text(
                            context.surfaceColors.onSurface.toString(),
                            style: context.fonts.caption1,
                          ),
                          const Icon(Icons.layers),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              'Nadpisanie dekoracji',
              style: context.fonts.title2,
            ),
            const Surface(
              borderRadius: BorderRadius.all(Radius.circular(28)),
              decoration: BoxDecoration(
                color: Color(0xFFFFE04B),
              ),
              padding: EdgeInsets.all(20),
              child: Row(
                spacing: 12,
                children: [
                  Icon(Icons.contrast),
                  Expanded(
                    child: Text(
                      'Tło jest nadpisane, a tekst i ikona automatycznie '
                      'otrzymują kolor o lepszym kontraście.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SurfacePreview extends StatelessWidget {
  const _SurfacePreview({required this.role});

  final SurfaceThemes role;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.values.spacing,
      children: [
        Row(
          spacing: context.values.spacingS,
          children: [
            const Icon(Icons.texture),
            Expanded(
              child: Text(
                role.name,
                style: context.fonts.subtitle2Stronger,
              ),
            ),
            Flexible(
              child: Text(
                '#${context.surfaceColors.background.toARGB32().toRadixString(16).padLeft(8, '0')}',
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: context.fonts.caption1Strong,
              ),
            ),
          ],
        ),
        const Text(
          'Podstawowy tekst dziedziczy onSurface z najbliższego Surface.',
        ),
        Wrap(
          spacing: context.values.spacingS,
          runSpacing: context.values.spacingS,
          children: [
            Button(
              buttonType: .primary,
              onPressed: () {},
              child: const Text('Primary'),
            ),
            Button(
              buttonType: .secondary,
              onPressed: () {},
              child: const Text('Secondary'),
            ),
            Button(
              buttonType: .text,
              onPressed: () {},
              child: const Text('Text'),
            ),
            Button.icon(
              buttonType: .textRadio,
              onPressed: () {},
              icon: const Icon(Icons.radio_button_unchecked),
              label: const Text('Radio'),
            ),
            Button.icon(
              buttonType: .textRadioOn,
              onPressed: () {},
              icon: const Icon(Icons.radio_button_checked),
              label: const Text('Radio active'),
            ),
          ],
        ),
      ],
    );
  }
}
