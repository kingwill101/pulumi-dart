// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_index_metadata_config.dart';

class const GetAiIndexMetadata({
  /// The configuration of the Matching Engine Index.
  required final pulumi.Input<List<GetAiIndexMetadataConfig>> configs,

  /// Allows inserting, updating  or deleting the contents of the Matching Engine Index.
  /// The string must be a valid Cloud Storage directory path. If this
  /// field is set when calling IndexService.UpdateIndex, then no other
  /// Index field can be also updated as part of the same call.
  /// The expected structure and format of the files this URI points to is
  /// described at https://cloud.google.com/vertex-ai/docs/matching-engine/using-matching-engine#input-data-format
  required final pulumi.Input<String> contentsDeltaUri,

  /// If this field is set together with contentsDeltaUri when calling IndexService.UpdateIndex,
  /// then existing content of the Index will be replaced by the data from the contentsDeltaUri.
  required final pulumi.Input<bool> isCompleteOverwrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs':
          pulumi.Input.mapInputValue<
            List<GetAiIndexMetadataConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiIndexMetadataConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'contentsDeltaUri': contentsDeltaUri,
      'isCompleteOverwrite': isCompleteOverwrite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeInput(
        map['configs'],
        (value) =>
            pulumi.decodeObjectList(value, GetAiIndexMetadataConfig.fromMap),
      ),
      contentsDeltaUri: pulumi.decodeInput(
        map['contentsDeltaUri'],
        pulumi.decodeString,
      ),
      isCompleteOverwrite: pulumi.decodeInput(
        map['isCompleteOverwrite'],
        pulumi.decodeBool,
      ),
    );
  }
}
