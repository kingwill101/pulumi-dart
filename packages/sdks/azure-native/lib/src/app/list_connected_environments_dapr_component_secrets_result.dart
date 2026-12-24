// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_secret_response.dart';

/// Result data returned by listConnectedEnvironmentsDaprComponentSecrets.
class const ListConnectedEnvironmentsDaprComponentSecretsResult({
  /// Collection of secrets used by a Dapr component
  final List<DaprSecretResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DaprSecretResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, DaprSecretResponse.fromMap),
      ),
    );
  }
}
