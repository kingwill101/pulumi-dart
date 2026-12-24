// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_filter_response.dart';

/// Definition of ReplicationRuleAndOperator
class const ReplicationRuleAndOperatorResponse({
  /// An object key name prefix that identifies the subset of objects to which the rule applies.
  final pulumi.Input<String?>? prefix,

  /// An array of tags containing key and value pairs.
  final pulumi.Input<List<TagFilterResponse>?>? tagFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': ?prefix,
      'tagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagFilterResponse>,
            List<Map<String, dynamic>>
          >(
            tagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  TagFilterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      tagFilters: pulumi.decodeOptionalInput(
        map['tagFilters'],
        (value) => pulumi.decodeObjectList(value, TagFilterResponse.fromMap),
      ),
    );
  }
}
