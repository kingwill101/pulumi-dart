// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NamedResourcesStringSlice contains a slice of strings.
class const NamedResourcesStringSlicePatch({
  /// Strings is the slice of strings.
  final pulumi.Input<List<String>?>? strings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'strings': ?strings};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      strings: pulumi.decodeOptionalInput(
        map['strings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
