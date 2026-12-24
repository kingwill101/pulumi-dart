// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_token_condition.dart';
import 'account_token_policy.dart';

/// Input properties used for looking up and filtering AccountToken resources.
class const AccountTokenState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<AccountTokenCondition?>? condition,

  /// The email address of the user who created the token at the time of
  /// creation. Only present for Account Owned API Tokens when a creator email
  /// was available.
  final pulumi.Input<String?>? creatorEmailAtCreation,

  /// The expiration time on or after which the JWT MUST NOT be accepted for processing.
  final pulumi.Input<String?>? expiresOn,

  /// The time on which the token was created.
  final pulumi.Input<String?>? issuedOn,

  /// Last time the token was used.
  final pulumi.Input<String?>? lastUsedOn,

  /// Last time the token was modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Token name.
  final pulumi.Input<String?>? name,

  /// The time before which the token MUST NOT be accepted for processing.
  final pulumi.Input<String?>? notBefore,

  /// List of access policies assigned to the token.
  final pulumi.Input<List<AccountTokenPolicy>?>? policies,

  /// The identifier of the service that provisioned the token. For an
  /// OAuth-provisioned token, this is the OAuth client identifier. Present
  /// when `provisionerType` is present and null when the identifier is
  /// unavailable.
  final pulumi.Input<String?>? provisionerId,

  /// The type of service that provisioned the token. Only present for
  /// provisioned Account Owned API Tokens.
  final pulumi.Input<String?>? provisionerType,

  /// Status of the token.
  /// Available values: "active", "disabled", "expired".
  final pulumi.Input<String?>? status,

  /// The prefix of the token value, before the first underscore. Use it with
  /// `tokenSuffix` to identify a token. Only present for tokens created or
  /// rolled after this field was added.
  final pulumi.Input<String?>? tokenPrefix,

  /// The last 4 characters of the token value. Use it with `tokenPrefix` to
  /// identify a token. It is not unique. Only present for tokens created or
  /// rolled after this field was added.
  final pulumi.Input<String?>? tokenSuffix,

  /// The token value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            AccountTokenCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'creatorEmailAtCreation': ?creatorEmailAtCreation,
      'expiresOn': ?expiresOn,
      'issuedOn': ?issuedOn,
      'lastUsedOn': ?lastUsedOn,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'notBefore': ?notBefore,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountTokenPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  AccountTokenPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisionerId': ?provisionerId,
      'provisionerType': ?provisionerType,
      'status': ?status,
      'tokenPrefix': ?tokenPrefix,
      'tokenSuffix': ?tokenSuffix,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        AccountTokenCondition.fromMap,
      ),
      creatorEmailAtCreation: pulumi.decodeOptionalInput(
        map['creatorEmailAtCreation'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      issuedOn: pulumi.decodeOptionalInput(
        map['issuedOn'],
        pulumi.decodeString,
      ),
      lastUsedOn: pulumi.decodeOptionalInput(
        map['lastUsedOn'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, AccountTokenPolicy.fromMap),
      ),
      provisionerId: pulumi.decodeOptionalInput(
        map['provisionerId'],
        pulumi.decodeString,
      ),
      provisionerType: pulumi.decodeOptionalInput(
        map['provisionerType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tokenPrefix: pulumi.decodeOptionalInput(
        map['tokenPrefix'],
        pulumi.decodeString,
      ),
      tokenSuffix: pulumi.decodeOptionalInput(
        map['tokenSuffix'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
