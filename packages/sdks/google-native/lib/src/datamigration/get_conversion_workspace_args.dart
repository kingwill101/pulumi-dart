// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_v1_get_conversion_workspace_args_doc}
/// Arguments for getConversionWorkspace.
/// {@endtemplate}
/// {@macro pulumi_datamigration_v1_get_conversion_workspace_args_doc}
class const GetConversionWorkspaceArgs({
  required final pulumi.Input<String> conversionWorkspaceId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversionWorkspaceId': conversionWorkspaceId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversionWorkspaceId: pulumi.decodeInput(
        map['conversionWorkspaceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
