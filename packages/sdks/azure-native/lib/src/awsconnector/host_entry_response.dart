// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of HostEntry
class const HostEntryResponse({
  /// The hostname to use in the ``/etc/hosts`` entry.
  final pulumi.Input<String?>? hostname,

  /// The IP address to use in the ``/etc/hosts`` entry.
  final pulumi.Input<String?>? ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostname': ?hostname, 'ipAddress': ?ipAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
