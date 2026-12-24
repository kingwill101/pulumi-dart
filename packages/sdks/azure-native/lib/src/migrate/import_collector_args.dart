// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'import_collector_properties.dart';

/// {@template pulumi_migrate_import_collector_args_doc}
/// The set of arguments for ImportCollector.
/// {@endtemplate}
/// {@macro pulumi_migrate_import_collector_args_doc}
class const ImportCollectorArgs({
  final pulumi.Input<String?>? eTag,

  /// Unique name of a Import collector within a project.
  final pulumi.Input<String?>? importCollectorName,

  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,
  final pulumi.Input<ImportCollectorProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'importCollectorName': ?importCollectorName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ImportCollectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      importCollectorName: pulumi.decodeOptionalInput(
        map['importCollectorName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ImportCollectorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
