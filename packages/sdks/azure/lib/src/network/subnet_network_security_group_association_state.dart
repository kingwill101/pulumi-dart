// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SubnetNetworkSecurityGroupAssociation resources.
class const SubnetNetworkSecurityGroupAssociationState({
  /// The ID of the Network Security Group which should be associated with the Subnet. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkSecurityGroupId,

  /// The ID of the Subnet. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkSecurityGroupId': ?networkSecurityGroupId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkSecurityGroupId: pulumi.decodeOptionalInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
