// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grant_constraint.dart';

/// Input properties used for looking up and filtering Grant resources.
class const GrantState({
  /// Structure that you can use to allow certain operations in the grant only when the desired encryption context is present. See `constraints` Block for details. For more information about encryption context, see [Encryption Context](https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html).
  final pulumi.Input<List<GrantConstraint>?>? constraints,

  /// List of grant tokens to be used when creating the grant. See [Grant Tokens](https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token) for more information about grant tokens.
  final pulumi.Input<List<String>?>? grantCreationTokens,

  /// Unique identifier for the grant.
  final pulumi.Input<String?>? grantId,

  /// Grant token for the created grant. For more information, see [Grant Tokens](https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token).
  final pulumi.Input<String?>? grantToken,

  /// Principal that is given permission to perform the operations that the grant permits in ARN format. Note that due to eventual consistency issues around IAM principals, Terraform's state may not always be refreshed to reflect what is true in AWS.
  final pulumi.Input<String?>? granteePrincipal,

  /// Unique identifier for the customer master key (CMK) that the grant applies to. Specify the key ID or the ARN of the CMK. To specify a CMK in a different AWS account, you must use the key ARN.
  final pulumi.Input<String?>? keyId,

  /// Friendly name for identifying the grant.
  final pulumi.Input<String?>? name,

  /// List of operations that the grant permits. The permitted values are: `Decrypt`, `Encrypt`, `GenerateDataKey`, `GenerateDataKeyWithoutPlaintext`, `ReEncryptFrom`, `ReEncryptTo`, `Sign`, `Verify`, `GetPublicKey`, `CreateGrant`, `RetireGrant`, `DescribeKey`, `GenerateDataKeyPair`, or `GenerateDataKeyPairWithoutPlaintext`.
  final pulumi.Input<List<String>?>? operations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// If set to false (the default) the grants will be revoked upon deletion, and if set to true the grants will try to be retired upon deletion. Note that retiring grants requires special permissions, hence why we default to revoking grants. See [RetireGrant](https://docs.aws.amazon.com/kms/latest/APIReference/API_RetireGrant.html) for more information.
  final pulumi.Input<bool?>? retireOnDelete,

  /// Principal that is given permission to retire the grant by using RetireGrant operation in ARN format. Note that due to eventual consistency issues around IAM principals, Terraform's state may not always be refreshed to reflect what is true in AWS.
  final pulumi.Input<String?>? retiringPrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrantConstraint>,
            List<Map<String, dynamic>>
          >(
            constraints,
            (value) =>
                pulumi.Input.encodeList<GrantConstraint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'grantCreationTokens': ?grantCreationTokens,
      'grantId': ?grantId,
      'grantToken': ?grantToken,
      'granteePrincipal': ?granteePrincipal,
      'keyId': ?keyId,
      'name': ?name,
      'operations': ?operations,
      'region': ?region,
      'retireOnDelete': ?retireOnDelete,
      'retiringPrincipal': ?retiringPrincipal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraints: pulumi.decodeOptionalInput(
        map['constraints'],
        (value) => pulumi.decodeObjectList(value, GrantConstraint.fromMap),
      ),
      grantCreationTokens: pulumi.decodeOptionalInput(
        map['grantCreationTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      grantId: pulumi.decodeOptionalInput(map['grantId'], pulumi.decodeString),
      grantToken: pulumi.decodeOptionalInput(
        map['grantToken'],
        pulumi.decodeString,
      ),
      granteePrincipal: pulumi.decodeOptionalInput(
        map['granteePrincipal'],
        pulumi.decodeString,
      ),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retireOnDelete: pulumi.decodeOptionalInput(
        map['retireOnDelete'],
        pulumi.decodeBool,
      ),
      retiringPrincipal: pulumi.decodeOptionalInput(
        map['retiringPrincipal'],
        pulumi.decodeString,
      ),
    );
  }
}
