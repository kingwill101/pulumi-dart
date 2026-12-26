// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:appwrite_taskboard_web/components/header.dart' as _header;
import 'package:appwrite_taskboard_web/components/login_form.dart'
    as _login_form;
import 'package:appwrite_taskboard_web/constants/theme.dart' as _theme;
import 'package:appwrite_taskboard_web/pages/about.dart' as _about;
import 'package:appwrite_taskboard_web/pages/home.dart' as _home;
import 'package:appwrite_taskboard_web/app.dart' as _app;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {_app.App: ClientTarget<_app.App>('app')},
  styles: () => [
    ..._theme.styles,
    ..._app.AppState.styles,
    ..._header.Header.styles,
    ..._login_form.LoginFormState.styles,
    ..._about.About.styles,
    ..._home.Home.styles,
  ],
);
