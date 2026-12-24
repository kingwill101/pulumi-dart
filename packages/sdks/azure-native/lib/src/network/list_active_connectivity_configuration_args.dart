// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_active_connectivity_configuration_args_doc}
/// Arguments for listActiveConnectivityConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_list_active_connectivity_configuration_args_doc}
class const ListActiveConnectivityConfigurationArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// List of regions.
  final pulumi.Input<List<String>?>? regions,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// When present, the value can be passed to a subsequent query call (together with the same query and scopes used in the current request) to retrieve the next page of data.
  final pulumi.Input<String?>? skipToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerName': networkManagerName,
      'regions': ?regions,
      'resourceGroupName': resourceGroupName,
      'skipToken': ?skipToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
