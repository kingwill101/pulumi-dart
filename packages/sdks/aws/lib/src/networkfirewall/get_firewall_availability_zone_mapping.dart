// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallAvailabilityZoneMapping({
  /// ID of the Availability Zone where the firewall endpoint is located.
  required final pulumi.Input<String> availabilityZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'availabilityZoneId': availabilityZoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneId: pulumi.decodeInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
