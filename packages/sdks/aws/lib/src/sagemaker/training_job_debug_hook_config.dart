// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'training_job_debug_hook_config_collection_configuration.dart';

class const TrainingJobDebugHookConfig({
  /// List of tensor collections to configure for the debug hook. Maximum of 20. See `collectionConfigurations` below.
  final pulumi.Input<List<TrainingJobDebugHookConfigCollectionConfiguration>?>?
  collectionConfigurations,

  /// Map of parameters for the debug hook. Maximum of 20 entries.
  final pulumi.Input<Map<String, String>?>? hookParameters,

  /// Local path where debug output is written.
  final pulumi.Input<String?>? localPath,

  /// S3 URI where debug output is stored.
  required final pulumi.Input<String> s3OutputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrainingJobDebugHookConfigCollectionConfiguration>,
            List<Map<String, dynamic>>
          >(
            collectionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  TrainingJobDebugHookConfigCollectionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hookParameters': ?hookParameters,
      'localPath': ?localPath,
      's3OutputPath': s3OutputPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionConfigurations: pulumi.decodeOptionalInput(
        map['collectionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          TrainingJobDebugHookConfigCollectionConfiguration.fromMap,
        ),
      ),
      hookParameters: pulumi.decodeOptionalInput(
        map['hookParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
      s3OutputPath: pulumi.decodeInput(
        map['s3OutputPath'],
        pulumi.decodeString,
      ),
    );
  }
}
