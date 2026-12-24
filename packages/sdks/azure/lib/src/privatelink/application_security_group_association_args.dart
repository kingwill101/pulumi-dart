// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatelink_application_security_group_association_application_security_group_association_args_doc}
/// The set of arguments for ApplicationSecurityGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_privatelink_application_security_group_association_application_security_group_association_args_doc}
class const ApplicationSecurityGroupAssociationArgs({
  /// The id of application security group to associate. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationSecurityGroupId,

  /// The id of private endpoint to associate. Changing this forces a new resource to be created.
  required final pulumi.Input<String> privateEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationSecurityGroupId': applicationSecurityGroupId,
      'privateEndpointId': privateEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationSecurityGroupId: pulumi.decodeInput(
        map['applicationSecurityGroupId'],
        pulumi.decodeString,
      ),
      privateEndpointId: pulumi.decodeInput(
        map['privateEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
