// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_network_manager_deployment_status_args_doc}
/// Arguments for listNetworkManagerDeploymentStatus.
/// {@endtemplate}
/// {@macro pulumi_network_list_network_manager_deployment_status_args_doc}
class const ListNetworkManagerDeploymentStatusArgs({
  /// List of deployment types.
  final pulumi.Input<List<dynamic>?>? deploymentTypes,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// List of locations.
  final pulumi.Input<List<String>?>? regions,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Continuation token for pagination, capturing the next page size and offset, as well as the context of the query.
  final pulumi.Input<String?>? skipToken,

  /// An optional query parameter which specifies the maximum number of records to be returned by the server.
  final pulumi.Input<int?>? top,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentTypes': ?deploymentTypes,
      'networkManagerName': networkManagerName,
      'regions': ?regions,
      'resourceGroupName': resourceGroupName,
      'skipToken': ?skipToken,
      'top': ?top,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentTypes: pulumi.decodeOptionalInput(
        map['deploymentTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skipToken: pulumi.decodeOptionalInput(
        map['skipToken'],
        pulumi.decodeString,
      ),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
    );
  }
}
