// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_control_rules_response.dart';
import 'replication_status_response.dart';
import 'system_data_response.dart';
import 'target_region_response.dart';

/// Result data returned by getGalleryInVMAccessControlProfileVersion.
class const GetGalleryInVMAccessControlProfileVersionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// This property allows you to specify if the requests will be allowed to access the host endpoints. Possible values are: 'Allow', 'Deny'.
  final String? defaultAccess,

  /// If set to true, Virtual Machines deployed from the latest version of the Resource Profile won't use this Profile version.
  final bool? excludeFromLatest,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// This property allows you to specify whether the access control rules are in Audit mode, in Enforce mode or Disabled. Possible values are: 'Audit', 'Enforce' or 'Disabled'.
  final String? mode,

  /// The name of the resource
  final String? name,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The timestamp for when the Resource Profile Version is published.
  final String? publishedDate,

  /// This is the replication status of the gallery image version.
  final ReplicationStatusResponse? replicationStatus,

  /// This is the Access Control Rules specification for an inVMAccessControlProfile version.
  final AccessControlRulesResponse? rules,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The target regions where the Resource Profile version is going to be replicated to. This property is updatable.
  final List<TargetRegionResponse>? targetLocations,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'defaultAccess': ?defaultAccess,
      'excludeFromLatest': ?excludeFromLatest,
      'id': ?id,
      'location': ?location,
      'mode': ?mode,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publishedDate': ?publishedDate,
      'replicationStatus': ?replicationStatus?.toMap(),
      'rules': ?rules?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetLocations': ?switch (targetLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TargetRegionResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultAccess: pulumi.decodeOptional(
        map['defaultAccess'],
        pulumi.decodeString,
      ),
      excludeFromLatest: pulumi.decodeOptional(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publishedDate: pulumi.decodeOptional(
        map['publishedDate'],
        pulumi.decodeString,
      ),
      replicationStatus: pulumi.decodeNullableObject(
        map['replicationStatus'],
        ReplicationStatusResponse.fromMap,
      ),
      rules: pulumi.decodeNullableObject(
        map['rules'],
        AccessControlRulesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetLocations: pulumi.decodeOptional(
        map['targetLocations'],
        (value) => pulumi.decodeObjectList(value, TargetRegionResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
