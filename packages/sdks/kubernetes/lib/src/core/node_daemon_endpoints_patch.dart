// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_endpoint_patch.dart';

/// NodeDaemonEndpoints lists ports opened by daemons running on the Node.
class const NodeDaemonEndpointsPatch({
  /// Endpoint on which Kubelet is listening.
  final pulumi.Input<DaemonEndpointPatch?>? kubeletEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeletEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonEndpointPatch,
            Map<String, dynamic>
          >(kubeletEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeletEndpoint: pulumi.decodeOptionalObjectInput(
        map['kubeletEndpoint'],
        DaemonEndpointPatch.fromMap,
      ),
    );
  }
}
