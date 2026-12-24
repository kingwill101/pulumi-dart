// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The mapping content.
class const IotMappingPropertiesResponse({
  /// The mapping.
  final pulumi.Input<dynamic>? content,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], (value) => value),
    );
  }
}
