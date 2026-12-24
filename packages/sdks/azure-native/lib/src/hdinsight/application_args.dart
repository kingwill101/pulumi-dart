// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_properties.dart';

/// {@template pulumi_hdinsight_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_hdinsight_application_args_doc}
class const ApplicationArgs({
  /// The constant value for the application name.
  final pulumi.Input<String?>? applicationName,

  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The properties of the application.
  final pulumi.Input<ApplicationProperties?>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The tags for the application.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'clusterName': clusterName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ApplicationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
