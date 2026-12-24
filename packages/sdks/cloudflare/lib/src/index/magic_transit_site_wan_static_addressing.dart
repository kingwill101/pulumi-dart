// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicTransitSiteWanStaticAddressing({
  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> address,

  /// A valid IPv4 address.
  required final pulumi.Input<String> gatewayAddress,

  /// A valid CIDR notation representing an IP range.
  final pulumi.Input<String?>? secondaryAddress,

  /// Gateway address for the secondary connector of a high availability site.
  final pulumi.Input<String?>? secondaryGatewayAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'gatewayAddress': gatewayAddress,
      'secondaryAddress': ?secondaryAddress,
      'secondaryGatewayAddress': ?secondaryGatewayAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      gatewayAddress: pulumi.decodeInput(
        map['gatewayAddress'],
        pulumi.decodeString,
      ),
      secondaryAddress: pulumi.decodeOptionalInput(
        map['secondaryAddress'],
        pulumi.decodeString,
      ),
      secondaryGatewayAddress: pulumi.decodeOptionalInput(
        map['secondaryGatewayAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
