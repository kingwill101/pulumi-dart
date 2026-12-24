// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_pool_param.dart';
import 'get_storage_pool_resource_status.dart';
import 'get_storage_pool_status.dart';

/// Result data returned by getStoragePool.
class const GetStoragePoolResult({
  final String? capacityProvisioningType,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final String? id,
  final String? kind,
  final String? labelFingerprint,
  final Map<String, String>? labels,
  final String? name,
  final List<GetStoragePoolParam>? params,
  final String? performanceProvisioningType,
  final String? poolProvisionedCapacityGb,
  final String? poolProvisionedIops,
  final String? poolProvisionedThroughput,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetStoragePoolResourceStatus>? resourceStatuses,
  final List<GetStoragePoolStatus>? statuses,
  final String? storagePoolType,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProvisioningType': ?capacityProvisioningType,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'id': ?id,
      'kind': ?kind,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'name': ?name,
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetStoragePoolParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'performanceProvisioningType': ?performanceProvisioningType,
      'poolProvisionedCapacityGb': ?poolProvisionedCapacityGb,
      'poolProvisionedIops': ?poolProvisionedIops,
      'poolProvisionedThroughput': ?poolProvisionedThroughput,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'resourceStatuses': ?switch (resourceStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStoragePoolResourceStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetStoragePoolStatus, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'storagePoolType': ?storagePoolType,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityProvisioningType: pulumi.decodeOptional(
        map['capacityProvisioningType'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(value, GetStoragePoolParam.fromMap),
      ),
      performanceProvisioningType: pulumi.decodeOptional(
        map['performanceProvisioningType'],
        pulumi.decodeString,
      ),
      poolProvisionedCapacityGb: pulumi.decodeOptional(
        map['poolProvisionedCapacityGb'],
        pulumi.decodeString,
      ),
      poolProvisionedIops: pulumi.decodeOptional(
        map['poolProvisionedIops'],
        pulumi.decodeString,
      ),
      poolProvisionedThroughput: pulumi.decodeOptional(
        map['poolProvisionedThroughput'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceStatuses: pulumi.decodeOptional(
        map['resourceStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetStoragePoolResourceStatus.fromMap,
        ),
      ),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) => pulumi.decodeObjectList(value, GetStoragePoolStatus.fromMap),
      ),
      storagePoolType: pulumi.decodeOptional(
        map['storagePoolType'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
