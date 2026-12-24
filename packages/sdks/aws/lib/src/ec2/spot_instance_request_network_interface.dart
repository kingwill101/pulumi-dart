// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpotInstanceRequestNetworkInterface({
  /// Whether or not to delete the network interface on instance termination. Defaults to `false`. Currently, the only valid value is `false`, as this is only supported when creating new network interfaces when launching an instance.
  final pulumi.Input<bool?>? deleteOnTermination,

  /// Integer index of the network interface attachment. Limited by instance type.
  required final pulumi.Input<int> deviceIndex,

  /// Integer index of the network card. Limited by instance type. The default index is `0`.
  final pulumi.Input<int?>? networkCardIndex,

  /// ID of the network interface to attach.
  required final pulumi.Input<String> networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': ?deleteOnTermination,
      'deviceIndex': deviceIndex,
      'networkCardIndex': ?networkCardIndex,
      'networkInterfaceId': networkInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      deviceIndex: pulumi.decodeInput(map['deviceIndex'], pulumi.decodeInt),
      networkCardIndex: pulumi.decodeOptionalInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
