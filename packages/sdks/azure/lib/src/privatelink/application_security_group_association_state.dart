// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationSecurityGroupAssociation resources.
class const ApplicationSecurityGroupAssociationState({
  /// The id of application security group to associate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationSecurityGroupId,

  /// The id of private endpoint to associate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationSecurityGroupId': ?applicationSecurityGroupId,
      'privateEndpointId': ?privateEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationSecurityGroupId: pulumi.decodeOptionalInput(
        map['applicationSecurityGroupId'],
        pulumi.decodeString,
      ),
      privateEndpointId: pulumi.decodeOptionalInput(
        map['privateEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
