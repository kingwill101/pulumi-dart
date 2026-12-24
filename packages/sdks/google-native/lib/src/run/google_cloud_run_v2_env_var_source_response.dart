// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_secret_key_selector_response.dart';

/// EnvVarSource represents a source for the value of an EnvVar.
class const GoogleCloudRunV2EnvVarSourceResponse({
  /// Selects a secret and a specific version from Cloud Secret Manager.
  required final pulumi.Input<GoogleCloudRunV2SecretKeySelectorResponse>
  secretKeyRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretKeyRef':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2SecretKeySelectorResponse,
            Map<String, dynamic>
          >(secretKeyRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretKeyRef: pulumi.decodeObjectInput(
        map['secretKeyRef'],
        GoogleCloudRunV2SecretKeySelectorResponse.fromMap,
      ),
    );
  }
}
