// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kendra_get_query_suggestions_block_list_get_query_suggestions_block_list_args_doc}
/// Arguments for getQuerySuggestionsBlockList.
/// {@endtemplate}
/// {@macro pulumi_kendra_get_query_suggestions_block_list_get_query_suggestions_block_list_args_doc}
class const GetQuerySuggestionsBlockListArgs({
  /// Identifier of the index that contains the block list.
  required final pulumi.Input<String> indexId,

  /// Identifier of the block list.
  required final pulumi.Input<String> querySuggestionsBlockListId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Metadata that helps organize the block list you create.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexId': indexId,
      'querySuggestionsBlockListId': querySuggestionsBlockListId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexId: pulumi.decodeInput(map['indexId'], pulumi.decodeString),
      querySuggestionsBlockListId: pulumi.decodeInput(
        map['querySuggestionsBlockListId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
