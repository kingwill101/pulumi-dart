// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcloud_cloud_connector_args_doc}
/// The set of arguments for CloudConnector.
/// {@endtemplate}
/// {@macro pulumi_hybridcloud_cloud_connector_args_doc}
class const CloudConnectorArgs({
  /// Account identifier of the remote cloud.
  final pulumi.Input<String?>? accountId,

  /// The name of the cloud connector resource
  final pulumi.Input<String?>? cloudConnectorName,

  /// The cloud connector type.
  final pulumi.Input<dynamic>? cloudType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'cloudConnectorName': ?cloudConnectorName,
      'cloudType': ?cloudType,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      cloudConnectorName: pulumi.decodeOptionalInput(
        map['cloudConnectorName'],
        pulumi.decodeString,
      ),
      cloudType: pulumi.decodeOptionalInput(map['cloudType'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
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
