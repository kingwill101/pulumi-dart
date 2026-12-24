// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cni configuration
class const CniConfigResponse({
  /// Pod Subnet
  required final pulumi.Input<String> podSubnet,

  /// Service subnet
  required final pulumi.Input<String> serviceSubnet,

  /// Cni type
  required final pulumi.Input<String> type,

  /// Cni version
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podSubnet': podSubnet,
      'serviceSubnet': serviceSubnet,
      'type': type,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podSubnet: pulumi.decodeInput(map['podSubnet'], pulumi.decodeString),
      serviceSubnet: pulumi.decodeInput(
        map['serviceSubnet'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
