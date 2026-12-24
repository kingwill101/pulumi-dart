// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_credential_kubeconfig_response.dart';
import 'hybrid_connection_config_response.dart';

/// Result data returned by listApplianceClusterUserCredential.
class const ListApplianceClusterUserCredentialResult({
  /// Contains the REP (rendezvous endpoint) and “Listener” access token from notification service (NS).
  final HybridConnectionConfigResponse? hybridConnectionConfig,

  /// The list of appliance kubeconfigs.
  final List<ApplianceCredentialKubeconfigResponse>? kubeconfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hybridConnectionConfig': ?hybridConnectionConfig?.toMap(),
      'kubeconfigs': ?switch (kubeconfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplianceCredentialKubeconfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hybridConnectionConfig: pulumi.decodeNullableObject(
        map['hybridConnectionConfig'],
        HybridConnectionConfigResponse.fromMap,
      ),
      kubeconfigs: pulumi.decodeOptional(
        map['kubeconfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplianceCredentialKubeconfigResponse.fromMap,
        ),
      ),
    );
  }
}
