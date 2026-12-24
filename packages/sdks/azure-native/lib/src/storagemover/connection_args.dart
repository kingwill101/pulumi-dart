// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_properties.dart';

/// {@template pulumi_storagemover_connection_args_doc}
/// The set of arguments for Connection.
/// {@endtemplate}
/// {@macro pulumi_storagemover_connection_args_doc}
class const ConnectionArgs({
  /// The name of the Connection resource.
  final pulumi.Input<String?>? connectionName,

  /// Connection properties.
  required final pulumi.Input<ConnectionProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Storage Mover resource.
  required final pulumi.Input<String> storageMoverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'properties':
          pulumi.Input.mapInputValue<
            ConnectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'storageMoverName': storageMoverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ConnectionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageMoverName: pulumi.decodeInput(
        map['storageMoverName'],
        pulumi.decodeString,
      ),
    );
  }
}
