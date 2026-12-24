// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePrimaryNetworkInterface({
  /// Whether the network interface will be deleted when the instance terminates.
  final pulumi.Input<bool?>? deleteOnTermination,

  /// ID of the network interface to attach.
  required final pulumi.Input<String> networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': ?deleteOnTermination,
      'networkInterfaceId': networkInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
