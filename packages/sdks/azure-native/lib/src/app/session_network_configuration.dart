// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Session network configuration.
class const SessionNetworkConfiguration({
  /// Network status for the sessions.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
