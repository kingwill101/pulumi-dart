// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_ipaddress.dart';

/// Multi subnet ip configuration for an availability group listener.
class const MultiSubnetIpConfiguration({
  /// Private IP address.
  required final pulumi.Input<PrivateIPAddress> privateIpAddress,

  /// SQL virtual machine instance resource id that are enrolled into the availability group listener.
  required final pulumi.Input<String> sqlVirtualMachineInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIpAddress':
          pulumi.Input.mapInputValue<PrivateIPAddress, Map<String, dynamic>>(
            privateIpAddress,
            (value) => value.toMap(),
          ),
      'sqlVirtualMachineInstance': sqlVirtualMachineInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIpAddress: pulumi.decodeObjectInput(
        map['privateIpAddress'],
        PrivateIPAddress.fromMap,
      ),
      sqlVirtualMachineInstance: pulumi.decodeInput(
        map['sqlVirtualMachineInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
