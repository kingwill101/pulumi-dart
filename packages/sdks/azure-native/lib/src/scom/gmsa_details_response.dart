// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gmsa Details
class const GmsaDetailsResponse({
  /// Frontend DNS name for Load Balancer which will be used by Agents to initiate communication
  final pulumi.Input<String?>? dnsName,

  /// gMSA account under which context all Management Server services will run
  final pulumi.Input<String?>? gmsaAccount,

  /// Frontend IP configuration for Load Balancer, which should be an available IP in customer VNet
  final pulumi.Input<String?>? loadBalancerIP,

  /// OnPrem AD Computer Group where we will join VMs for ease of management
  final pulumi.Input<String?>? managementServerGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'gmsaAccount': ?gmsaAccount,
      'loadBalancerIP': ?loadBalancerIP,
      'managementServerGroupName': ?managementServerGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      gmsaAccount: pulumi.decodeOptionalInput(
        map['gmsaAccount'],
        pulumi.decodeString,
      ),
      loadBalancerIP: pulumi.decodeOptionalInput(
        map['loadBalancerIP'],
        pulumi.decodeString,
      ),
      managementServerGroupName: pulumi.decodeOptionalInput(
        map['managementServerGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
