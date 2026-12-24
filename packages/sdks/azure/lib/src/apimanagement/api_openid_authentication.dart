// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiOpenidAuthentication({
  /// How to send token to the server. A list of zero or more methods. Valid values are `authorizationHeader` and `query`.
  final pulumi.Input<List<String>?>? bearerTokenSendingMethods,

  /// OpenID Connect provider identifier. The name of an OpenID Connect Provider.
  required final pulumi.Input<String> openidProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bearerTokenSendingMethods': ?bearerTokenSendingMethods,
      'openidProviderName': openidProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bearerTokenSendingMethods: pulumi.decodeOptionalInput(
        map['bearerTokenSendingMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      openidProviderName: pulumi.decodeInput(
        map['openidProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
