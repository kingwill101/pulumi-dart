// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_external_network_args_doc}
/// Arguments for getExternalNetwork.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_external_network_args_doc}
class const GetExternalNetworkArgs({
  /// Name of the External Network.
  required final pulumi.Input<String> externalNetworkName,

  /// Name of the L3 Isolation Domain.
  required final pulumi.Input<String> l3IsolationDomainName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalNetworkName': externalNetworkName,
      'l3IsolationDomainName': l3IsolationDomainName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalNetworkName: pulumi.decodeInput(
        map['externalNetworkName'],
        pulumi.decodeString,
      ),
      l3IsolationDomainName: pulumi.decodeInput(
        map['l3IsolationDomainName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
