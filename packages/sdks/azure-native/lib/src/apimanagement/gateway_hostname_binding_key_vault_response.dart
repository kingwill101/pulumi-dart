// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_hostname_binding_key_vault_last_status_response.dart';

class const GatewayHostnameBindingKeyVaultResponse({
  /// The default hostname of the data-plane gateway.
  final pulumi.Input<String?>? identityClientId,

  /// The last status of the Key Vault certificate fetch process.
  final pulumi.Input<GatewayHostnameBindingKeyVaultLastStatusResponse?>?
  lastStatus,

  /// The current provisioning state of the API Management gateway hostname binding.
  required final pulumi.Input<String> secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'lastStatus':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayHostnameBindingKeyVaultLastStatusResponse,
            Map<String, dynamic>
          >(lastStatus, (value) => value.toMap()),
      'secretId': secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      lastStatus: pulumi.decodeOptionalObjectInput(
        map['lastStatus'],
        GatewayHostnameBindingKeyVaultLastStatusResponse.fromMap,
      ),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
    );
  }
}
