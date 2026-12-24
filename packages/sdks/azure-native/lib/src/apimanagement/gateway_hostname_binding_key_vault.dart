// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewayHostnameBindingKeyVault({
  /// The default hostname of the data-plane gateway.
  final pulumi.Input<String?>? identityClientId,

  /// The current provisioning state of the API Management gateway hostname binding.
  required final pulumi.Input<String> secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'secretId': secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
    );
  }
}
