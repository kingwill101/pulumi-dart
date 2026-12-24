// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkInterfaceSecurityGroupAssociation resources.
class const NetworkInterfaceSecurityGroupAssociationState({
  /// The ID of the Network Interface. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkInterfaceId,

  /// The ID of the Network Security Group which should be attached to the Network Interface. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkSecurityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceId': ?networkInterfaceId,
      'networkSecurityGroupId': ?networkSecurityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      networkSecurityGroupId: pulumi.decodeOptionalInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
