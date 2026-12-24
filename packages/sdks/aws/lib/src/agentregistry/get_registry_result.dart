// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_registry_approval_configuration.dart';
import 'get_registry_discovery_configuration.dart';
import 'get_registry_encryption_configuration.dart';

/// Result data returned by getRegistry.
class const GetRegistryResult({
  /// Approval configuration for registry records. See below.
  final List<GetRegistryApprovalConfiguration>? approvalConfigurations,

  /// Timestamp when the registry was created.
  final String? createdAt,

  /// Description of the registry.
  final String? description,

  /// Discovery configuration for the registry. See below.
  final List<GetRegistryDiscoveryConfiguration>? discoveryConfigurations,

  /// Server-side encryption configuration for the registry. See below.
  final List<GetRegistryEncryptionConfiguration>? encryptionConfigurations,

  /// Name of the registry.
  final String? name,
  final String? region,

  /// ARN of the registry.
  final String? registryArn,
  final String? registryId,

  /// Current status of the registry. Valid values: `CREATING`, `READY`, `UPDATING`, `DELETING`, `CREATE_FAILED`, `UPDATE_FAILED`, `DELETE_FAILED`.
  final String? status,

  /// Tags applied to the service-managed VPC resource.
  final Map<String, String>? tags,

  /// Timestamp when the registry was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalConfigurations': ?switch (approvalConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegistryApprovalConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'description': ?description,
      'discoveryConfigurations': ?switch (discoveryConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegistryDiscoveryConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'encryptionConfigurations': ?switch (encryptionConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegistryEncryptionConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'region': ?region,
      'registryArn': ?registryArn,
      'registryId': ?registryId,
      'status': ?status,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalConfigurations: pulumi.decodeOptional(
        map['approvalConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryApprovalConfiguration.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      discoveryConfigurations: pulumi.decodeOptional(
        map['discoveryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfiguration.fromMap,
        ),
      ),
      encryptionConfigurations: pulumi.decodeOptional(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryEncryptionConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      registryArn: pulumi.decodeOptional(
        map['registryArn'],
        pulumi.decodeString,
      ),
      registryId: pulumi.decodeOptional(map['registryId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
