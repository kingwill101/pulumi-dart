// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_id_connect_login.dart';
import 'open_id_connect_registration_v1.dart';

/// The configuration settings of the custom Open ID Connect provider.
class const CustomOpenIdConnectProviderV1({
  /// &lt;code&gt;false&lt;/code&gt; if the custom Open ID provider provider should not be enabled; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// The configuration settings of the login flow of the custom Open ID Connect provider.
  final pulumi.Input<OpenIdConnectLogin?>? login,

  /// The configuration settings of the app registration for the custom Open ID Connect provider.
  final pulumi.Input<OpenIdConnectRegistrationV1?>? registration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'login':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIdConnectLogin,
            Map<String, dynamic>
          >(login, (value) => value.toMap()),
      'registration':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIdConnectRegistrationV1,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      login: pulumi.decodeOptionalObjectInput(
        map['login'],
        OpenIdConnectLogin.fromMap,
      ),
      registration: pulumi.decodeOptionalObjectInput(
        map['registration'],
        OpenIdConnectRegistrationV1.fromMap,
      ),
    );
  }
}
