// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InstanceNetworkInterfaceAssociation
class const InstanceNetworkInterfaceAssociationResponse({
  /// &lt;p&gt;The carrier IP address associated with the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? carrierIp,

  /// &lt;p&gt;The customer-owned IP address associated with the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? customerOwnedIp,

  /// &lt;p&gt;The ID of the owner of the Elastic IP address.&lt;/p&gt;
  final pulumi.Input<String?>? ipOwnerId,

  /// &lt;p&gt;The public DNS name.&lt;/p&gt;
  final pulumi.Input<String?>? publicDnsName,

  /// &lt;p&gt;The public IP address or Elastic IP address bound to the network interface.&lt;/p&gt;
  final pulumi.Input<String?>? publicIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'carrierIp': ?carrierIp,
      'customerOwnedIp': ?customerOwnedIp,
      'ipOwnerId': ?ipOwnerId,
      'publicDnsName': ?publicDnsName,
      'publicIp': ?publicIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      carrierIp: pulumi.decodeOptionalInput(
        map['carrierIp'],
        pulumi.decodeString,
      ),
      customerOwnedIp: pulumi.decodeOptionalInput(
        map['customerOwnedIp'],
        pulumi.decodeString,
      ),
      ipOwnerId: pulumi.decodeOptionalInput(
        map['ipOwnerId'],
        pulumi.decodeString,
      ),
      publicDnsName: pulumi.decodeOptionalInput(
        map['publicDnsName'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeOptionalInput(
        map['publicIp'],
        pulumi.decodeString,
      ),
    );
  }
}
