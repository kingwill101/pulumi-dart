// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridconnectivity_get_public_cloud_connector_args_doc}
/// Arguments for getPublicCloudConnector.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_get_public_cloud_connector_args_doc}
class const GetPublicCloudConnectorArgs({
  /// Represent public cloud connectors resource.
  required final pulumi.Input<String> publicCloudConnector,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicCloudConnector': publicCloudConnector,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicCloudConnector: pulumi.decodeInput(
        map['publicCloudConnector'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
