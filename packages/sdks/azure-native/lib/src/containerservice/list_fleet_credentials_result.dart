// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_credential_result_response.dart';

/// Result data returned by listFleetCredentials.
class const ListFleetCredentialsResult({
  /// Array of base64-encoded Kubernetes configuration files.
  final List<FleetCredentialResultResponse>? kubeconfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeconfigs': ?switch (kubeconfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FleetCredentialResultResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeconfigs: pulumi.decodeOptional(
        map['kubeconfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          FleetCredentialResultResponse.fromMap,
        ),
      ),
    );
  }
}
