// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_secret_key_selector.dart';

/// EnvVarSource represents a source for the value of an EnvVar.
class const GoogleCloudRunV2EnvVarSource({
  /// Selects a secret and a specific version from Cloud Secret Manager.
  final pulumi.Input<GoogleCloudRunV2SecretKeySelector?>? secretKeyRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretKeyRef':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRunV2SecretKeySelector,
            Map<String, dynamic>
          >(secretKeyRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretKeyRef: pulumi.decodeOptionalObjectInput(
        map['secretKeyRef'],
        GoogleCloudRunV2SecretKeySelector.fromMap,
      ),
    );
  }
}
