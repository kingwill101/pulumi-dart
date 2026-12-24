// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecurity_v1beta1_get_security_profile_args_doc}
/// Arguments for getSecurityProfile.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_get_security_profile_args_doc}
class const GetSecurityProfileArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> securityProfileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'organizationId': organizationId,
      'securityProfileId': securityProfileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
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
