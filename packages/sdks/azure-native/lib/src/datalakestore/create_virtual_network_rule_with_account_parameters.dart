// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters used to create a new virtual network rule while creating a new Data Lake Store account.
class const CreateVirtualNetworkRuleWithAccountParameters({
  /// The unique name of the virtual network rule to create.
  required final pulumi.Input<String> name,

  /// The resource identifier for the subnet.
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
