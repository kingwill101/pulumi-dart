// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthProviderAuthProviderTypeParamsXaaAuthProviderClientSecretAuth({
  /// Required. The client identifier.
  required final pulumi.Input<String> clientId,

  /// Required. Input only. The client secret.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': clientSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
