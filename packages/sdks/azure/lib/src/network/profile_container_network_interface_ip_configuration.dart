// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProfileContainerNetworkInterfaceIpConfiguration({
  /// Specifies the name of the IP Configuration.
  required final pulumi.Input<String> name,

  /// Reference to the subnet associated with the IP Configuration.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'subnetId': subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
