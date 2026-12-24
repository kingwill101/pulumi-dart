// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workforce_pool_provider_key_key_data.dart';

/// {@template pulumi_iam_workforce_pool_provider_key_workforce_pool_provider_key_args_doc}
/// The set of arguments for WorkforcePoolProviderKey.
/// {@endtemplate}
/// {@macro pulumi_iam_workforce_pool_provider_key_workforce_pool_provider_key_args_doc}
class const WorkforcePoolProviderKeyArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Immutable. Public half of the asymmetric key.
  /// Structure is documented below.
  required final pulumi.Input<WorkforcePoolProviderKeyKeyData> keyData,

  /// The ID to use for the key, which becomes the final component of the resource name. This value must be 4-32 characters, and may contain the characters [a-z0-9-].
  required final pulumi.Input<String> keyId,

  /// The location for the resource.
  required final pulumi.Input<String> location,

  /// The ID of the provider.
  required final pulumi.Input<String> providerId,

  /// The purpose of the key.
  /// Possible values are: `ENCRYPTION`.
  required final pulumi.Input<String> use,

  /// The ID of the workforce pool.
  required final pulumi.Input<String> workforcePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'keyData':
          pulumi.Input.mapInputValue<
            WorkforcePoolProviderKeyKeyData,
            Map<String, dynamic>
          >(keyData, (value) => value.toMap()),
      'keyId': keyId,
      'location': location,
      'providerId': providerId,
      'use': use,
      'workforcePoolId': workforcePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      keyData: pulumi.decodeObjectInput(
        map['keyData'],
        WorkforcePoolProviderKeyKeyData.fromMap,
      ),
      keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      use: pulumi.decodeInput(map['use'], pulumi.decodeString),
      workforcePoolId: pulumi.decodeInput(
        map['workforcePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
