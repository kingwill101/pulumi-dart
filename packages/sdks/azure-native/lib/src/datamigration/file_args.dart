// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_file_properties.dart';

/// {@template pulumi_datamigration_file_args_doc}
/// The set of arguments for File.
/// {@endtemplate}
/// {@macro pulumi_datamigration_file_args_doc}
class const FileArgs({
  /// Name of the File
  final pulumi.Input<String?>? fileName,

  /// Name of the resource group
  required final pulumi.Input<String> groupName,

  /// Name of the project
  required final pulumi.Input<String> projectName,

  /// Custom file properties
  final pulumi.Input<ProjectFileProperties?>? properties,

  /// Name of the service
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileName': ?fileName,
      'groupName': groupName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectFileProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ProjectFileProperties.fromMap,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
