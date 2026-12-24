// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_wave_args_doc}
/// Arguments for getWave.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_wave_args_doc}
class const GetWaveArgs({
  /// Migrate Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Migration Wave Resource
  required final pulumi.Input<String> waveName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'waveName': waveName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      waveName: pulumi.decodeInput(map['waveName'], pulumi.decodeString),
    );
  }
}
