// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationFeatureTimewindowFilter({
  /// The latest timestamp the feature is enabled. The timestamp must be in RFC3339 format.
  final pulumi.Input<String?>? end,

  /// The earliest timestamp the feature is enabled. The timestamp must be in RFC3339 format.
  final pulumi.Input<String?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': ?end, 'start': ?start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
    );
  }
}
