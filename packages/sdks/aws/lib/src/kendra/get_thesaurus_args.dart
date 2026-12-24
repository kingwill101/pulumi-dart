// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kendra_get_thesaurus_get_thesaurus_args_doc}
/// Arguments for getThesaurus.
/// {@endtemplate}
/// {@macro pulumi_kendra_get_thesaurus_get_thesaurus_args_doc}
class const GetThesaurusArgs({
  /// Identifier of the index that contains the Thesaurus.
  required final pulumi.Input<String> indexId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Metadata that helps organize the Thesaurus you create.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier of the Thesaurus.
  required final pulumi.Input<String> thesaurusId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexId': indexId,
      'region': ?region,
      'tags': ?tags,
      'thesaurusId': thesaurusId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexId: pulumi.decodeInput(map['indexId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thesaurusId: pulumi.decodeInput(map['thesaurusId'], pulumi.decodeString),
    );
  }
}
