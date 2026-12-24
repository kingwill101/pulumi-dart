// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The high availability properties of the cluster.
class const HighAvailabilityPropertiesResponse({
  /// The target high availability mode requested for the cluster.
  final pulumi.Input<String?>? targetMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetMode': ?targetMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetMode: pulumi.decodeOptionalInput(
        map['targetMode'],
        pulumi.decodeString,
      ),
    );
  }
}
