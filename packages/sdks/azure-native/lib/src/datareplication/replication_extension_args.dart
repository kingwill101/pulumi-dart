// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_extension_model_properties.dart';

/// {@template pulumi_datareplication_replication_extension_args_doc}
/// The set of arguments for ReplicationExtension.
/// {@endtemplate}
/// {@macro pulumi_datareplication_replication_extension_args_doc}
class const ReplicationExtensionArgs({
  /// Replication extension model properties.
  required final pulumi.Input<ReplicationExtensionModelProperties> properties,

  /// The replication extension name.
  final pulumi.Input<String?>? replicationExtensionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The vault name.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            ReplicationExtensionModelProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'replicationExtensionName': ?replicationExtensionName,
      'resourceGroupName': resourceGroupName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ReplicationExtensionModelProperties.fromMap,
      ),
      replicationExtensionName: pulumi.decodeOptionalInput(
        map['replicationExtensionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
