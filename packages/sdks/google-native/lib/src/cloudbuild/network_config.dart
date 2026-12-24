// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_config_egress_option.dart';

/// Defines the network configuration for the pool.
class const NetworkConfig({
  /// Option to configure network egress for the workers.
  final pulumi.Input<NetworkConfigEgressOption?>? egressOption,

  /// Immutable. The network definition that the workers are peered to. If this section is left empty, the workers will be peered to `WorkerPool.project_id` on the service producer network. Must be in the format `projects/{project}/global/networks/{network}`, where `{project}` is a project number, such as `12345`, and `{network}` is the name of a VPC network in the project. See [Understanding network configuration options](https://cloud.google.com/build/docs/private-pools/set-up-private-pool-environment)
  required final pulumi.Input<String> peeredNetwork,

  /// Immutable. Subnet IP range within the peered network. This is specified in CIDR notation with a slash and the subnet prefix size. You can optionally specify an IP address before the subnet prefix value. e.g. `192.168.0.0/29` would specify an IP range starting at 192.168.0.0 with a prefix size of 29 bits. `/16` would specify a prefix size of 16 bits, with an automatically determined IP within the peered VPC. If unspecified, a value of `/24` will be used.
  final pulumi.Input<String?>? peeredNetworkIpRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressOption':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigEgressOption,
            String
          >(egressOption, (value) => value.wireValue),
      'peeredNetwork': peeredNetwork,
      'peeredNetworkIpRange': ?peeredNetworkIpRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressOption: pulumi.decodeEnumOptionalInput(
        map['egressOption'],
        NetworkConfigEgressOption.fromValue,
      ),
      peeredNetwork: pulumi.decodeInput(
        map['peeredNetwork'],
        pulumi.decodeString,
      ),
      peeredNetworkIpRange: pulumi.decodeOptionalInput(
        map['peeredNetworkIpRange'],
        pulumi.decodeString,
      ),
    );
  }
}
