// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpnConnectionRoute resources.
class const VpnConnectionRouteState({
  /// CIDR block associated with the local subnet of the customer network.
  final pulumi.Input<String?>? destinationCidrBlock,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPN connection.
  final pulumi.Input<String?>? vpnConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationCidrBlock': ?destinationCidrBlock,
      'region': ?region,
      'vpnConnectionId': ?vpnConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationCidrBlock: pulumi.decodeOptionalInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpnConnectionId: pulumi.decodeOptionalInput(
        map['vpnConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
