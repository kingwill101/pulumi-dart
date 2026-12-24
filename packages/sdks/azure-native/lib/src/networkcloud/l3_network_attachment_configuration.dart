// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class L3NetworkAttachmentConfiguration {
  /// The indication of whether this network will or will not perform IP address management and allocate IP addresses when attached.
  final pulumi.Input<dynamic>? ipamEnabled;

  /// The resource ID of the network that is being configured for attachment.
  final pulumi.Input<String> networkId;

  /// The indicator of how this network will be utilized by the Kubernetes cluster.
  final pulumi.Input<dynamic>? pluginType;

  /// Creates a new [L3NetworkAttachmentConfiguration].
  /// [ipamEnabled] The indication of whether this network will or will not perform IP address management and allocate IP addresses when attached.
  /// [networkId] The resource ID of the network that is being configured for attachment.
  /// [pluginType] The indicator of how this network will be utilized by the Kubernetes cluster.
  new({
    pulumi.Input<dynamic>? ipamEnabled,
    required this.networkId,
    pulumi.Input<dynamic>? pluginType,
  }) : ipamEnabled = ipamEnabled ?? pulumi.Input.fromValue('False'),
       pluginType = pluginType ?? pulumi.Input.fromValue('SRIOV');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipamEnabled': ?ipamEnabled,
      'networkId': networkId,
      'pluginType': ?pluginType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipamEnabled: pulumi.decodeOptionalInput(
        map['ipamEnabled'],
        (value) => value,
      ),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeString),
      pluginType: pulumi.decodeOptionalInput(
        map['pluginType'],
        (value) => value,
      ),
    );
  }
}
