// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_get_network_service_design_group_args_doc}
/// Arguments for getNetworkServiceDesignGroup.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_get_network_service_design_group_args_doc}
class const GetNetworkServiceDesignGroupArgs({
  /// The name of the network service design group.
  required final pulumi.Input<String> networkServiceDesignGroupName,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkServiceDesignGroupName': networkServiceDesignGroupName,
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkServiceDesignGroupName: pulumi.decodeInput(
        map['networkServiceDesignGroupName'],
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
