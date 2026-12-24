// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_pool_role_attachment_role_mapping.dart';

/// Input properties used for looking up and filtering IdentityPoolRoleAttachment resources.
class const IdentityPoolRoleAttachmentState({
  /// An identity pool ID in the format `REGION_GUID`.
  final pulumi.Input<String?>? identityPoolId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A List of Role Mapping.
  final pulumi.Input<List<IdentityPoolRoleAttachmentRoleMapping>?>?
  roleMappings,

  /// The map of roles associated with this pool. For a given role, the key will be either "authenticated" or "unauthenticated" and the value will be the Role ARN.
  final pulumi.Input<Map<String, String>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityPoolId': ?identityPoolId,
      'region': ?region,
      'roleMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<IdentityPoolRoleAttachmentRoleMapping>,
            List<Map<String, dynamic>>
          >(
            roleMappings,
            (value) =>
                pulumi.Input.encodeList<
                  IdentityPoolRoleAttachmentRoleMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roles': ?roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityPoolId: pulumi.decodeOptionalInput(
        map['identityPoolId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleMappings: pulumi.decodeOptionalInput(
        map['roleMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          IdentityPoolRoleAttachmentRoleMapping.fromMap,
        ),
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
