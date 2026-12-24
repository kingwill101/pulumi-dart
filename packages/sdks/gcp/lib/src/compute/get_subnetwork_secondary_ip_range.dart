// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSubnetworkSecondaryIpRange({
  /// The range of IP addresses belonging to this subnetwork
  /// secondary range.
  required final pulumi.Input<String> ipCidrRange,

  /// The name associated with this subnetwork secondary range, used
  /// when adding an alias IP range to a VM instance.
  required final pulumi.Input<String> rangeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipCidrRange': ipCidrRange,
      'rangeName': rangeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipCidrRange: pulumi.decodeInput(map['ipCidrRange'], pulumi.decodeString),
      rangeName: pulumi.decodeInput(map['rangeName'], pulumi.decodeString),
    );
  }
}
