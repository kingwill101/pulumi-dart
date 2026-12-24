// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkInterfaceApplicationSecurityGroupAssociation resources.
class const NetworkInterfaceApplicationSecurityGroupAssociationState({
  /// The ID of the Application Security Group which this Network Interface which should be connected to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationSecurityGroupId,

  /// The ID of the Network Interface. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationSecurityGroupId': ?applicationSecurityGroupId,
      'networkInterfaceId': ?networkInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationSecurityGroupId: pulumi.decodeOptionalInput(
        map['applicationSecurityGroupId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
