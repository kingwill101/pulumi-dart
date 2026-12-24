// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_host_group_instance_view_response.dart';
import 'dedicated_host_group_properties_additional_capabilities_response.dart';
import 'sub_resource_read_only_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDedicatedHostGroup.
class const GetDedicatedHostGroupResult({
  /// Enables or disables a capability on the dedicated host group. Minimum api-version: 2022-03-01.
  final DedicatedHostGroupPropertiesAdditionalCapabilitiesResponse?
  additionalCapabilities,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A list of references to all dedicated hosts in the dedicated host group.
  final List<SubResourceReadOnlyResponse>? hosts,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The dedicated host group instance view, which has the list of instance view of the dedicated hosts under the dedicated host group.
  final DedicatedHostGroupInstanceViewResponse? instanceView,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Number of fault domains that the host group can span.
  final int? platformFaultDomainCount,

  /// Specifies whether virtual machines or virtual machine scale sets can be placed automatically on the dedicated host group. Automatic placement means resources are allocated on dedicated hosts, that are chosen by Azure, under the dedicated host group. The value is defaulted to 'false' when not provided. Minimum api-version: 2020-06-01.
  final bool? supportAutomaticPlacement,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The availability zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCapabilities': ?additionalCapabilities?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'hosts': ?switch (hosts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SubResourceReadOnlyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceView': ?instanceView?.toMap(),
      'location': ?location,
      'name': ?name,
      'platformFaultDomainCount': ?platformFaultDomainCount,
      'supportAutomaticPlacement': ?supportAutomaticPlacement,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCapabilities: pulumi.decodeNullableObject(
        map['additionalCapabilities'],
        DedicatedHostGroupPropertiesAdditionalCapabilitiesResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hosts: pulumi.decodeOptional(
        map['hosts'],
        (value) =>
            pulumi.decodeObjectList(value, SubResourceReadOnlyResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        DedicatedHostGroupInstanceViewResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformFaultDomainCount: pulumi.decodeOptional(
        map['platformFaultDomainCount'],
        pulumi.decodeInt,
      ),
      supportAutomaticPlacement: pulumi.decodeOptional(
        map['supportAutomaticPlacement'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
