// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credential_result_response.dart';
import 'hybrid_connection_config_response.dart';

/// Result data returned by listConnectedClusterUserCredentials.
class const ListConnectedClusterUserCredentialsResult({
  /// Contains the REP (rendezvous endpoint) and “Sender” access token.
  final HybridConnectionConfigResponse? hybridConnectionConfig,

  /// Base64-encoded Kubernetes configuration file.
  final List<CredentialResultResponse>? kubeconfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hybridConnectionConfig': ?hybridConnectionConfig?.toMap(),
      'kubeconfigs': ?switch (kubeconfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CredentialResultResponse,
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
        (value) =>
            pulumi.decodeObjectList(value, CredentialResultResponse.fromMap),
      ),
    );
  }
}
