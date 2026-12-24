// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the source to which filter applies.
class const CustomBlocklistConfigResponse({
  /// If blocking would occur.
  final pulumi.Input<bool?>? blocking,

  /// Name of ContentFilter.
  final pulumi.Input<String?>? blocklistName,

  /// Content source to apply the Content Filters.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blocking': ?blocking,
      'blocklistName': ?blocklistName,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blocking: pulumi.decodeOptionalInput(map['blocking'], pulumi.decodeBool),
      blocklistName: pulumi.decodeOptionalInput(
        map['blocklistName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
