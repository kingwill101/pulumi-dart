// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceServicePropertyRegistrationType({
  /// (Output)
  /// Output only. The registration type of a service.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
