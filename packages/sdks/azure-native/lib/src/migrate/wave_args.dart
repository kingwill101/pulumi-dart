// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wave_properties.dart';

/// {@template pulumi_migrate_wave_args_doc}
/// The set of arguments for Wave.
/// {@endtemplate}
/// {@macro pulumi_migrate_wave_args_doc}
class const WaveArgs({
  /// Migrate Project Name
  required final pulumi.Input<String> projectName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<WaveProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Migration Wave Resource
  final pulumi.Input<String?>? waveName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            WaveProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'waveName': ?waveName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        WaveProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      waveName: pulumi.decodeOptionalInput(
        map['waveName'],
        pulumi.decodeString,
      ),
    );
  }
}
