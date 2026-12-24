// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_properties.dart';

/// {@template pulumi_migrate_server_collector_args_doc}
/// The set of arguments for ServerCollector.
/// {@endtemplate}
/// {@macro pulumi_migrate_server_collector_args_doc}
class const ServerCollectorArgs({
  final pulumi.Input<String?>? eTag,

  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,
  final pulumi.Input<CollectorProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Unique name of a Server collector within a project.
  final pulumi.Input<String?>? serverCollectorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serverCollectorName': ?serverCollectorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CollectorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverCollectorName: pulumi.decodeOptionalInput(
        map['serverCollectorName'],
        pulumi.decodeString,
      ),
    );
  }
}
