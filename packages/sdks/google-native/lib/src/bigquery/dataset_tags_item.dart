// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatasetTagsItem({
  /// [Required] The namespaced friendly name of the tag key, e.g. "12345/environment" where 12345 is org id.
  final pulumi.Input<String?>? tagKey,

  /// [Required] Friendly short name of the tag value, e.g. "production".
  final pulumi.Input<String?>? tagValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tagKey': ?tagKey, 'tagValue': ?tagValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagKey: pulumi.decodeOptionalInput(map['tagKey'], pulumi.decodeString),
      tagValue: pulumi.decodeOptionalInput(
        map['tagValue'],
        pulumi.decodeString,
      ),
    );
  }
}
