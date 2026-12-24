// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_config_response_tpu_v2alpha1.dart';

/// A network endpoint over which a TPU worker can be reached.
class const NetworkEndpointResponseTpuV2alpha1({
  /// The access config for the TPU worker.
  required final pulumi.Input<AccessConfigResponseTpuV2alpha1> accessConfig,

  /// The internal IP address of this network endpoint.
  required final pulumi.Input<String> ipAddress,

  /// The port of this network endpoint.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfig':
          pulumi.Input.mapInputValue<
            AccessConfigResponseTpuV2alpha1,
            Map<String, dynamic>
          >(accessConfig, (value) => value.toMap()),
      'ipAddress': ipAddress,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfig: pulumi.decodeObjectInput(
        map['accessConfig'],
        AccessConfigResponseTpuV2alpha1.fromMap,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
