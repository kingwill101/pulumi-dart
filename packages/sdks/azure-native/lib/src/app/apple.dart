// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apple_registration.dart';
import 'login_scopes.dart';

/// The configuration settings of the Apple provider.
class const Apple({
  /// &lt;code&gt;false&lt;/code&gt; if the Apple provider should not be enabled despite the set registration; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// The configuration settings of the login flow.
  final pulumi.Input<LoginScopes?>? login,

  /// The configuration settings of the Apple registration.
  final pulumi.Input<AppleRegistration?>? registration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'login':
          ?pulumi.Input.mapOptionalInputValue<
            LoginScopes,
            Map<String, dynamic>
          >(login, (value) => value.toMap()),
      'registration':
          ?pulumi.Input.mapOptionalInputValue<
            AppleRegistration,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      login: pulumi.decodeOptionalObjectInput(
        map['login'],
        LoginScopes.fromMap,
      ),
      registration: pulumi.decodeOptionalObjectInput(
        map['registration'],
        AppleRegistration.fromMap,
      ),
    );
  }
}
