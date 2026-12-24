// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credential_result_response.dart';

/// Result data returned by listManagedClusterMonitoringUserCredentials.
class const ListManagedClusterMonitoringUserCredentialsResult({
  /// Base64-encoded Kubernetes configuration file.
  final List<CredentialResultResponse>? kubeconfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      kubeconfigs: pulumi.decodeOptional(
        map['kubeconfigs'],
        (value) =>
            pulumi.decodeObjectList(value, CredentialResultResponse.fromMap),
      ),
    );
  }
}
