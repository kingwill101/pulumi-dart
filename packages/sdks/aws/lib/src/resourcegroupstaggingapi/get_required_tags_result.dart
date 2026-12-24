// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_required_tags_required_tag.dart';

/// Result data returned by getRequiredTags.
class const GetRequiredTagsResult({
  final String? region,

  /// List of required tag configurations. See `requiredTags` below.
  final List<GetRequiredTagsRequiredTag>? requiredTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'requiredTags': ?switch (requiredTags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRequiredTagsRequiredTag,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requiredTags: pulumi.decodeOptional(
        map['requiredTags'],
        (value) =>
            pulumi.decodeObjectList(value, GetRequiredTagsRequiredTag.fromMap),
      ),
    );
  }
}
