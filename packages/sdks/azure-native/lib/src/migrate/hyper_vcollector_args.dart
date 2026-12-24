// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_properties.dart';

/// {@template pulumi_migrate_hyper_vcollector_args_doc}
/// The set of arguments for HyperVCollector.
/// {@endtemplate}
/// {@macro pulumi_migrate_hyper_vcollector_args_doc}
class const HyperVCollectorArgs({
  final pulumi.Input<String?>? eTag,

  /// Unique name of a Hyper-V collector within a project.
  final pulumi.Input<String?>? hyperVCollectorName,

  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,
  final pulumi.Input<CollectorProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'hyperVCollectorName': ?hyperVCollectorName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      hyperVCollectorName: pulumi.decodeOptionalInput(
        map['hyperVCollectorName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CollectorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
