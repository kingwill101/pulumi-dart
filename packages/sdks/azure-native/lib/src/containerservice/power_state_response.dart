// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the Power State of the cluster
class const PowerStateResponse({
  /// Tells whether the cluster is Running or Stopped
  final pulumi.Input<String?>? code,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
    );
  }
}
