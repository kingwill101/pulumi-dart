// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionAppSlotAuthSettingsActiveDirectory({
  /// Allowed audience values to consider when validating JWTs issued by Azure Active Directory.
  final pulumi.Input<List<String>?>? allowedAudiences,

  /// The Client ID of this relying party application. Enables OpenIDConnection authentication with Azure Active Directory.
  required final pulumi.Input<String> clientId,

  /// The Client Secret of this relying party application. If no secret is provided, implicit flow will be used.
  final pulumi.Input<String?>? clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAudiences': ?allowedAudiences,
      'clientId': clientId,
      'clientSecret': ?clientSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAudiences: pulumi.decodeOptionalInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
