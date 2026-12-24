// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_machine_reported_properties_response.dart';
import 'operation_detail_response.dart';
import 'ownership_voucher_details_response.dart';
import 'provisioning_details_response.dart';
import 'site_details_response.dart';

/// Properties for edge machine.
class const EdgeMachinePropertiesResponse({
  /// Link to Arc Gateway ARM resource Id
  final pulumi.Input<String?>? arcGatewayResourceId,

  /// Optional property to create arc machine in custom resource group.
  final pulumi.Input<String?>? arcMachineResourceGroupId,

  /// Arc machine instance resource id.
  final pulumi.Input<String?>? arcMachineResourceId,

  /// Tracks the ID of the consuming resource, setting the machine as in-use.
  required final pulumi.Input<String> claimedBy,

  /// Unique, immutable resource id.
  required final pulumi.Input<String> cloudId,

  /// machine connectivity status
  required final pulumi.Input<String> connectivityStatus,

  /// A machine can only be assigned to single device pool
  required final pulumi.Input<String> devicePoolResourceId,

  /// Edge Machine type.
  final pulumi.Input<String?>? edgeMachineKind,

  /// Last time data updated to service.
  required final pulumi.Input<String> lastSyncTimestamp,

  /// OS configuration status details
  required final pulumi.Input<String> machineState,

  /// operation status details for edge machine.
  required final pulumi.Input<List<OperationDetailResponse>> operationDetails,

  /// Ownership voucher details for provisioned machine.
  final pulumi.Input<OwnershipVoucherDetailsResponse?>? ownershipVoucherDetails,

  /// Details for device provisioning.
  final pulumi.Input<ProvisioningDetailsResponse?>? provisioningDetails,

  /// The provisioning state of a resource.
  required final pulumi.Input<String> provisioningState,

  /// Reported properties for edge machine.
  required final pulumi.Input<EdgeMachineReportedPropertiesResponse>
  reportedProperties,

  /// Service fetches common configuration from site.
  final pulumi.Input<SiteDetailsResponse?>? siteDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcGatewayResourceId': ?arcGatewayResourceId,
      'arcMachineResourceGroupId': ?arcMachineResourceGroupId,
      'arcMachineResourceId': ?arcMachineResourceId,
      'claimedBy': claimedBy,
      'cloudId': cloudId,
      'connectivityStatus': connectivityStatus,
      'devicePoolResourceId': devicePoolResourceId,
      'edgeMachineKind': ?edgeMachineKind,
      'lastSyncTimestamp': lastSyncTimestamp,
      'machineState': machineState,
      'operationDetails':
          pulumi.Input.mapInputValue<
            List<OperationDetailResponse>,
            List<Map<String, dynamic>>
          >(
            operationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  OperationDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ownershipVoucherDetails':
          ?pulumi.Input.mapOptionalInputValue<
            OwnershipVoucherDetailsResponse,
            Map<String, dynamic>
          >(ownershipVoucherDetails, (value) => value.toMap()),
      'provisioningDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisioningDetailsResponse,
            Map<String, dynamic>
          >(provisioningDetails, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'reportedProperties':
          pulumi.Input.mapInputValue<
            EdgeMachineReportedPropertiesResponse,
            Map<String, dynamic>
          >(reportedProperties, (value) => value.toMap()),
      'siteDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteDetailsResponse,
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
      claimedBy: pulumi.decodeInput(map['claimedBy'], pulumi.decodeString),
      cloudId: pulumi.decodeInput(map['cloudId'], pulumi.decodeString),
      connectivityStatus: pulumi.decodeInput(
        map['connectivityStatus'],
        pulumi.decodeString,
      ),
      devicePoolResourceId: pulumi.decodeInput(
        map['devicePoolResourceId'],
        pulumi.decodeString,
      ),
      edgeMachineKind: pulumi.decodeOptionalInput(
        map['edgeMachineKind'],
        pulumi.decodeString,
      ),
      lastSyncTimestamp: pulumi.decodeInput(
        map['lastSyncTimestamp'],
        pulumi.decodeString,
      ),
      machineState: pulumi.decodeInput(
        map['machineState'],
        pulumi.decodeString,
      ),
      operationDetails: pulumi.decodeInput(
        map['operationDetails'],
        (value) =>
            pulumi.decodeObjectList(value, OperationDetailResponse.fromMap),
      ),
      ownershipVoucherDetails: pulumi.decodeOptionalObjectInput(
        map['ownershipVoucherDetails'],
        OwnershipVoucherDetailsResponse.fromMap,
      ),
      provisioningDetails: pulumi.decodeOptionalObjectInput(
        map['provisioningDetails'],
        ProvisioningDetailsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reportedProperties: pulumi.decodeObjectInput(
        map['reportedProperties'],
        EdgeMachineReportedPropertiesResponse.fromMap,
      ),
      siteDetails: pulumi.decodeOptionalObjectInput(
        map['siteDetails'],
        SiteDetailsResponse.fromMap,
      ),
    );
  }
}
