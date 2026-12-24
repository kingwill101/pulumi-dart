// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayGatewayIpConfiguration({
  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The ID of the subnet the private link configuration is connected to.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'name': name, 'subnetId': subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
