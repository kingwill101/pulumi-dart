// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ies for the solution content item
class const MetadataCategoriesResponse({
  /// domain for the solution content item
  final pulumi.Input<List<String>?>? domains,

  /// Industry verticals for the solution content item
  final pulumi.Input<List<String>?>? verticals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domains': ?domains, 'verticals': ?verticals};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verticals: pulumi.decodeOptionalInput(
        map['verticals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
