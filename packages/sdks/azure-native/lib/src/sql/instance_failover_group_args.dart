// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_failover_group_read_only_endpoint.dart';
import 'instance_failover_group_read_write_endpoint.dart';
import 'managed_instance_pair_info.dart';
import 'partner_region_info.dart';

/// {@template pulumi_sql_instance_failover_group_args_doc}
/// The set of arguments for InstanceFailoverGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_instance_failover_group_args_doc}
class const InstanceFailoverGroupArgs({
  /// The name of the failover group.
  final pulumi.Input<String?>? failoverGroupName,

  /// The name of the region where the resource is located.
  required final pulumi.Input<String> locationName,

  /// List of managed instance pairs in the failover group.
  required final pulumi.Input<List<ManagedInstancePairInfo>>
  managedInstancePairs,

  /// Partner region information for the failover group.
  required final pulumi.Input<List<PartnerRegionInfo>> partnerRegions,

  /// Read-only endpoint of the failover group instance.
  final pulumi.Input<InstanceFailoverGroupReadOnlyEndpoint?>? readOnlyEndpoint,

  /// Read-write endpoint of the failover group instance.
  required final pulumi.Input<InstanceFailoverGroupReadWriteEndpoint>
  readWriteEndpoint,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Type of the geo-secondary instance. Set 'Standby' if the instance is used as a DR option only.
  final pulumi.Input<dynamic>? secondaryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverGroupName': ?failoverGroupName,
      'locationName': locationName,
      'managedInstancePairs':
          pulumi.Input.mapInputValue<
            List<ManagedInstancePairInfo>,
            List<Map<String, dynamic>>
          >(
            managedInstancePairs,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedInstancePairInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'partnerRegions':
          pulumi.Input.mapInputValue<
            List<PartnerRegionInfo>,
            List<Map<String, dynamic>>
          >(
            partnerRegions,
            (value) =>
                pulumi.Input.encodeList<
                  PartnerRegionInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readOnlyEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFailoverGroupReadOnlyEndpoint,
            Map<String, dynamic>
          >(readOnlyEndpoint, (value) => value.toMap()),
      'readWriteEndpoint':
          pulumi.Input.mapInputValue<
            InstanceFailoverGroupReadWriteEndpoint,
            Map<String, dynamic>
          >(readWriteEndpoint, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'secondaryType': ?secondaryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverGroupName: pulumi.decodeOptionalInput(
        map['failoverGroupName'],
        pulumi.decodeString,
      ),
      locationName: pulumi.decodeInput(
        map['locationName'],
        pulumi.decodeString,
      ),
      managedInstancePairs: pulumi.decodeInput(
        map['managedInstancePairs'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedInstancePairInfo.fromMap),
      ),
      partnerRegions: pulumi.decodeInput(
        map['partnerRegions'],
        (value) => pulumi.decodeObjectList(value, PartnerRegionInfo.fromMap),
      ),
      readOnlyEndpoint: pulumi.decodeOptionalObjectInput(
        map['readOnlyEndpoint'],
        InstanceFailoverGroupReadOnlyEndpoint.fromMap,
      ),
      readWriteEndpoint: pulumi.decodeObjectInput(
        map['readWriteEndpoint'],
        InstanceFailoverGroupReadWriteEndpoint.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryType: pulumi.decodeOptionalInput(
        map['secondaryType'],
        (value) => value,
      ),
    );
  }
}
