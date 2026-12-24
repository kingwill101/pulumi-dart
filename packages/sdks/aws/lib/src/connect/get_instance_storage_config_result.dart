// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_storage_config_storage_config.dart';

/// Result data returned by getInstanceStorageConfig.
class const GetInstanceStorageConfigResult({
  final String? associationId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,
  final String? region,
  final String? resourceType,

  /// Specifies the storage configuration options for the Connect Instance. Documented below.
  final List<GetInstanceStorageConfigStorageConfig>? storageConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationId': ?associationId,
      'id': ?id,
      'instanceId': ?instanceId,
      'region': ?region,
      'resourceType': ?resourceType,
      'storageConfigs': ?switch (storageConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceStorageConfigStorageConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationId: pulumi.decodeOptional(
        map['associationId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
      storageConfigs: pulumi.decodeOptional(
        map['storageConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceStorageConfigStorageConfig.fromMap,
        ),
      ),
    );
  }
}
