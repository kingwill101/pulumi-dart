// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_index_metadata_config.dart';

class const AiIndexMetadata({
  /// The configuration of the Matching Engine Index.
  /// Structure is documented below.
  required final pulumi.Input<AiIndexMetadataConfig> config,

  /// Allows inserting, updating  or deleting the contents of the Matching Engine Index.
  /// The string must be a valid Cloud Storage directory path. If this
  /// field is set when calling IndexService.UpdateIndex, then no other
  /// Index field can be also updated as part of the same call.
  /// The expected structure and format of the files this URI points to is
  /// described at https://cloud.google.com/vertex-ai/docs/matching-engine/using-matching-engine#input-data-format
  final pulumi.Input<String?>? contentsDeltaUri,

  /// If this field is set together with contentsDeltaUri when calling IndexService.UpdateIndex,
  /// then existing content of the Index will be replaced by the data from the contentsDeltaUri.
  final pulumi.Input<bool?>? isCompleteOverwrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            AiIndexMetadataConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'contentsDeltaUri': ?contentsDeltaUri,
      'isCompleteOverwrite': ?isCompleteOverwrite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        AiIndexMetadataConfig.fromMap,
      ),
      contentsDeltaUri: pulumi.decodeOptionalInput(
        map['contentsDeltaUri'],
        pulumi.decodeString,
      ),
      isCompleteOverwrite: pulumi.decodeOptionalInput(
        map['isCompleteOverwrite'],
        pulumi.decodeBool,
      ),
    );
  }
}
