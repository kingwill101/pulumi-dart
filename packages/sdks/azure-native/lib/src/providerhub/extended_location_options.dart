// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExtendedLocationOptions({
  final pulumi.Input<dynamic>? supportedPolicy,

  /// The type.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'supportedPolicy': ?supportedPolicy,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportedPolicy: pulumi.decodeOptionalInput(
        map['supportedPolicy'],
        (value) => value,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
