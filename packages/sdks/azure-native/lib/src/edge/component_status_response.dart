// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Component Status
class const ComponentStatusResponse({
  /// Component name
  final pulumi.Input<String?>? name,

  /// Component status
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
