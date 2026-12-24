// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scmetadata_entity.dart';
import 'stream_governance_config.dart';

/// {@template pulumi_confluent_organization_environment_by_id_args_doc}
/// The set of arguments for OrganizationEnvironmentById.
/// {@endtemplate}
/// {@macro pulumi_confluent_organization_environment_by_id_args_doc}
class const OrganizationEnvironmentByIdArgs({
  /// Confluent environment id
  final pulumi.Input<String?>? environmentId,

  /// Type of environment
  final pulumi.Input<String?>? kind,

  /// Metadata of the record
  final pulumi.Input<SCMetadataEntity?>? metadata,

  /// Organization resource name
  required final pulumi.Input<String> organizationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Stream governance configuration
  final pulumi.Input<StreamGovernanceConfig?>? streamGovernanceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': ?environmentId,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            SCMetadataEntity,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'organizationName': organizationName,
      'resourceGroupName': resourceGroupName,
      'streamGovernanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            StreamGovernanceConfig,
            Map<String, dynamic>
          >(streamGovernanceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        SCMetadataEntity.fromMap,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      streamGovernanceConfig: pulumi.decodeOptionalObjectInput(
        map['streamGovernanceConfig'],
        StreamGovernanceConfig.fromMap,
      ),
    );
  }
}
