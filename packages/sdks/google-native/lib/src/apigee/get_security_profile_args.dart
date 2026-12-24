// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_security_profile_args_doc}
/// Arguments for getSecurityProfile.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_security_profile_args_doc}
class const GetSecurityProfileArgs({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> securityProfileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'securityProfileId': securityProfileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      securityProfileId: pulumi.decodeInput(
        map['securityProfileId'],
        pulumi.decodeString,
      ),
    );
  }
}
