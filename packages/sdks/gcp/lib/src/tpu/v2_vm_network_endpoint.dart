// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_vm_network_endpoint_access_config.dart';

class const V2VmNetworkEndpoint({
  /// (Output)
  /// The access config for the TPU worker.
  /// Structure is documented below.
  final pulumi.Input<List<V2VmNetworkEndpointAccessConfig>?>? accessConfigs,

  /// (Output)
  /// The internal IP address of this network endpoint.
  final pulumi.Input<String?>? ipAddress,

  /// (Output)
  /// The port of this network endpoint.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2VmNetworkEndpointAccessConfig>,
            List<Map<String, dynamic>>
          >(
            accessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  V2VmNetworkEndpointAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipAddress': ?ipAddress,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfigs: pulumi.decodeOptionalInput(
        map['accessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          V2VmNetworkEndpointAccessConfig.fromMap,
        ),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
