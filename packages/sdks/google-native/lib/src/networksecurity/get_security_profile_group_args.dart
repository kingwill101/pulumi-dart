// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecurity_v1beta1_get_security_profile_group_args_doc}
/// Arguments for getSecurityProfileGroup.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_get_security_profile_group_args_doc}
class const GetSecurityProfileGroupArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> securityProfileGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'organizationId': organizationId,
      'securityProfileGroupId': securityProfileGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      securityProfileGroupId: pulumi.decodeInput(
        map['securityProfileGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
