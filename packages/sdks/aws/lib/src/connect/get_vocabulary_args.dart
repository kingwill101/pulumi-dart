// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_vocabulary_get_vocabulary_args_doc}
/// Arguments for getVocabulary.
/// {@endtemplate}
/// {@macro pulumi_connect_get_vocabulary_get_vocabulary_args_doc}
class const GetVocabularyArgs({
  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific Vocabulary by name
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the Vocabulary.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Returns information on a specific Vocabulary by Vocabulary ID
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `vocabularyId` is required.
  final pulumi.Input<String?>? vocabularyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'vocabularyId': ?vocabularyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vocabularyId: pulumi.decodeOptionalInput(
        map['vocabularyId'],
        pulumi.decodeString,
      ),
    );
  }
}
