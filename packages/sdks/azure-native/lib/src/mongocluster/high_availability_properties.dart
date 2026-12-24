// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The high availability properties of the cluster.
class const HighAvailabilityProperties({
  /// The target high availability mode requested for the cluster.
  final pulumi.Input<dynamic>? targetMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetMode': ?targetMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetMode: pulumi.decodeOptionalInput(
        map['targetMode'],
        (value) => value,
      ),
    );
  }
}
