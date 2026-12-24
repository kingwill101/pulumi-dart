// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerCapabilities({
  /// List of linux capabilities to add.
  final pulumi.Input<List<String>?>? adds,

  /// List of linux capabilities to drop.
  final pulumi.Input<List<String>?>? drops,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'adds': ?adds, 'drops': ?drops};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adds: pulumi.decodeOptionalInput(
        map['adds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      drops: pulumi.decodeOptionalInput(
        map['drops'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
