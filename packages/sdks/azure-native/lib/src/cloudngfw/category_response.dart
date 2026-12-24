// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// URL/EDL to match
class const CategoryResponse({
  /// feed list
  required final pulumi.Input<List<String>> feeds,

  /// custom URL
  required final pulumi.Input<List<String>> urlCustom,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'feeds': feeds, 'urlCustom': urlCustom};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      feeds: pulumi.decodeInput(
        map['feeds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      urlCustom: pulumi.decodeInput(
        map['urlCustom'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
