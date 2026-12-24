// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ownership_voucher_details.dart';
import 'provisioning_details.dart';
import 'site_details.dart';

/// Properties for edge machine.
class const EdgeMachineProperties({
  /// Link to Arc Gateway ARM resource Id
  final pulumi.Input<String?>? arcGatewayResourceId,

  /// Optional property to create arc machine in custom resource group.
  final pulumi.Input<String?>? arcMachineResourceGroupId,

  /// Arc machine instance resource id.
  final pulumi.Input<String?>? arcMachineResourceId,

  /// Edge Machine type.
  final pulumi.Input<dynamic>? edgeMachineKind,

  /// Ownership voucher details for provisioned machine.
  final pulumi.Input<OwnershipVoucherDetails?>? ownershipVoucherDetails,

  /// Details for device provisioning.
  final pulumi.Input<ProvisioningDetails?>? provisioningDetails,

  /// Service fetches common configuration from site.
  final pulumi.Input<SiteDetails?>? siteDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcGatewayResourceId': ?arcGatewayResourceId,
      'arcMachineResourceGroupId': ?arcMachineResourceGroupId,
      'arcMachineResourceId': ?arcMachineResourceId,
      'edgeMachineKind': ?edgeMachineKind,
      'ownershipVoucherDetails':
          ?pulumi.Input.mapOptionalInputValue<
            OwnershipVoucherDetails,
            Map<String, dynamic>
          >(ownershipVoucherDetails, (value) => value.toMap()),
      'provisioningDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisioningDetails,
            Map<String, dynamic>
          >(provisioningDetails, (value) => value.toMap()),
      'siteDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteDetails,
            Map<String, dynamic>
          >(siteDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcGatewayResourceId: pulumi.decodeOptionalInput(
        map['arcGatewayResourceId'],
        pulumi.decodeString,
      ),
      arcMachineResourceGroupId: pulumi.decodeOptionalInput(
        map['arcMachineResourceGroupId'],
        pulumi.decodeString,
      ),
      arcMachineResourceId: pulumi.decodeOptionalInput(
        map['arcMachineResourceId'],
        pulumi.decodeString,
      ),
      edgeMachineKind: pulumi.decodeOptionalInput(
        map['edgeMachineKind'],
        (value) => value,
      ),
      ownershipVoucherDetails: pulumi.decodeOptionalObjectInput(
        map['ownershipVoucherDetails'],
        OwnershipVoucherDetails.fromMap,
      ),
      provisioningDetails: pulumi.decodeOptionalObjectInput(
        map['provisioningDetails'],
        ProvisioningDetails.fromMap,
      ),
      siteDetails: pulumi.decodeOptionalObjectInput(
        map['siteDetails'],
        SiteDetails.fromMap,
      ),
    );
  }
}
