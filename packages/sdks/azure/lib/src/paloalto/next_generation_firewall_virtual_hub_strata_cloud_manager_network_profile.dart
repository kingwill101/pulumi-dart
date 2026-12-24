// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NextGenerationFirewallVirtualHubStrataCloudManagerNetworkProfile({
  /// A list of Public IP IDs to use for Egress NAT.
  final pulumi.Input<List<String>?>? egressNatIpAddressIds,

  /// A list of Egress NAT IP addresses.
  final pulumi.Input<List<String>?>? egressNatIpAddresses,

  /// The IP of trusted subnet for UDR.
  final pulumi.Input<String?>? ipOfTrustForUserDefinedRoutes,

  /// The ID of the Palo Alto Network Virtual Appliance in the VHub. Changing this forces a new Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager to be created.
  required final pulumi.Input<String> networkVirtualApplianceId,

  /// A list of Public IP IDs to use for this Next Generation Firewall.
  required final pulumi.Input<List<String>> publicIpAddressIds,

  /// A list of public IPs associated with this Next Generation Firewall.
  final pulumi.Input<List<String>?>? publicIpAddresses,

  /// A list of trusted ranges to use for the Network.
  final pulumi.Input<List<String>?>? trustedAddressRanges,

  /// The ID of trusted subnet.
  final pulumi.Input<String?>? trustedSubnetId,

  /// The ID of untrusted subnet.
  final pulumi.Input<String?>? untrustedSubnetId,

  /// The ID of the Virtual Hub this Next Generation Firewall will be deployed in. Changing this forces a new Palo Alto Next Generation Firewall Virtual Hub Strata Cloud Manager to be created.
  required final pulumi.Input<String> virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressNatIpAddressIds': ?egressNatIpAddressIds,
      'egressNatIpAddresses': ?egressNatIpAddresses,
      'ipOfTrustForUserDefinedRoutes': ?ipOfTrustForUserDefinedRoutes,
      'networkVirtualApplianceId': networkVirtualApplianceId,
      'publicIpAddressIds': publicIpAddressIds,
      'publicIpAddresses': ?publicIpAddresses,
      'trustedAddressRanges': ?trustedAddressRanges,
      'trustedSubnetId': ?trustedSubnetId,
      'untrustedSubnetId': ?untrustedSubnetId,
      'virtualHubId': virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressNatIpAddressIds: pulumi.decodeOptionalInput(
        map['egressNatIpAddressIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      egressNatIpAddresses: pulumi.decodeOptionalInput(
        map['egressNatIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipOfTrustForUserDefinedRoutes: pulumi.decodeOptionalInput(
        map['ipOfTrustForUserDefinedRoutes'],
        pulumi.decodeString,
      ),
      networkVirtualApplianceId: pulumi.decodeInput(
        map['networkVirtualApplianceId'],
        pulumi.decodeString,
      ),
      publicIpAddressIds: pulumi.decodeInput(
        map['publicIpAddressIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedAddressRanges: pulumi.decodeOptionalInput(
        map['trustedAddressRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedSubnetId: pulumi.decodeOptionalInput(
        map['trustedSubnetId'],
        pulumi.decodeString,
      ),
      untrustedSubnetId: pulumi.decodeOptionalInput(
        map['untrustedSubnetId'],
        pulumi.decodeString,
      ),
      virtualHubId: pulumi.decodeInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
