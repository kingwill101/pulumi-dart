// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devtestlab_get_artifact_source_args_doc}
/// Arguments for getArtifactSource.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_get_artifact_source_args_doc}
class const GetArtifactSourceArgs({
  /// Specify the $expand query. Example: 'properties($select=displayName)'
  final pulumi.Input<String?>? expand,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The name of the artifact source.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'labName': labName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
