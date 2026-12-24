// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_controller_response.dart';

/// SDN Integration config to deploy AzureStackHCI Cluster.
class const SdnIntegrationResponse({
  /// network controller config for SDN Integration to deploy AzureStackHCI Cluster.
  final pulumi.Input<NetworkControllerResponse?>? networkController,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkController':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkControllerResponse,
            Map<String, dynamic>
          >(networkController, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkController: pulumi.decodeOptionalObjectInput(
        map['networkController'],
        NetworkControllerResponse.fromMap,
      ),
    );
  }
}
