// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_get_configuration_group_schema_args_doc}
/// Arguments for getConfigurationGroupSchema.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_get_configuration_group_schema_args_doc}
class const GetConfigurationGroupSchemaArgs({
  /// The name of the configuration group schema.
  required final pulumi.Input<String> configurationGroupSchemaName,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupSchemaName': configurationGroupSchemaName,
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupSchemaName: pulumi.decodeInput(
        map['configurationGroupSchemaName'],
        pulumi.decodeString,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
