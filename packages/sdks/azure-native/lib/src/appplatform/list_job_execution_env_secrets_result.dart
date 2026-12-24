// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_response.dart';

/// Result data returned by listJobExecutionEnvSecrets.
class const ListJobExecutionEnvSecretsResult({
  /// Collection of resources.
  final List<SecretResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SecretResponse, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, SecretResponse.fromMap),
      ),
    );
  }
}
