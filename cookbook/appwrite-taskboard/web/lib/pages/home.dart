import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/login_form.dart';
import '../constants/theme.dart';

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'home', [
      img(src: 'images/logo.svg', width: 56, classes: 'logo'),
      h1(classes: 'page-title', [.text('Appwrite Taskboard')]),
      p(classes: 'page-subtitle', [
        .text(
          'Your tasks, synced between web and mobile. Sign in '
          'with Appwrite to get started.',
        ),
      ]),
      const LoginForm(),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.home', [
      css('&').styles(
        display: .flex,
        flexDirection: .column,
        alignItems: .center,
        gap: .all(1.em),
        width: 100.percent,
        padding: .symmetric(horizontal: 1.em, vertical: 2.em),
        boxSizing: .borderBox,
      ),
      css('.logo').styles(margin: .only(bottom: 0.25.em)),
      css('.page-title').styles(
        margin: .only(bottom: 0.25.em),
        textAlign: .center,
      ),
      css('.page-subtitle').styles(
        maxWidth: 34.rem,
        margin: .only(bottom: 1.em),
        color: mutedColor,
        fontSize: 1.125.rem,
        textAlign: .center,
      ),
    ]),
  ];
}
