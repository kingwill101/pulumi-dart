// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'preprocessing_config.dart';

/// Input asset.
class const InputType({
  /// A unique key for this input. Must be specified when using advanced mapping and edit lists.
  final pulumi.Input<String?>? key,

  /// Preprocessing configurations.
  final pulumi.Input<PreprocessingConfig?>? preprocessingConfig,

  /// URI of the media. Input files must be at least 5 seconds in duration and stored in Cloud Storage (for example, `gs://bucket/inputs/file.mp4`). If empty, the value is populated from Job.input_uri. See [Supported input and output formats](https://cloud.google.com/transcoder/docs/concepts/supported-input-and-output-formats).
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'preprocessingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PreprocessingConfig,
            Map<String, dynamic>
          >(preprocessingConfig, (value) => value.toMap()),
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      preprocessingConfig: pulumi.decodeOptionalObjectInput(
        map['preprocessingConfig'],
        PreprocessingConfig.fromMap,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
