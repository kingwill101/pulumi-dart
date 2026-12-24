// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Plan({
  /// Plan accessibility
  final pulumi.Input<dynamic>? accessibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessibility': ?accessibility};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessibility: pulumi.decodeOptionalInput(
        map['accessibility'],
        (value) => value,
      ),
    );
  }
}
