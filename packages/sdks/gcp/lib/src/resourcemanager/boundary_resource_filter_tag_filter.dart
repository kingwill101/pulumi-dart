// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BoundaryResourceFilterTagFilter({
  /// The namespaced name of the tag key, in the form
  /// `{parent_id}/{tag_key_short_name}`, for example `123456789012/env`.
  required final pulumi.Input<String> tagKey,

  /// The allowed short name of the tag value, for example `production`.
  /// A project matches this tag filter if its effective tag value for
  /// the given `tagKey` matches this value.
  required final pulumi.Input<String> tagValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tagKey': tagKey, 'tagValue': tagValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagKey: pulumi.decodeInput(map['tagKey'], pulumi.decodeString),
      tagValue: pulumi.decodeInput(map['tagValue'], pulumi.decodeString),
    );
  }
}
