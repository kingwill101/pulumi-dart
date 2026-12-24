// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_tokens_result_condition.dart';
import 'get_account_tokens_result_policy.dart';

class const GetAccountTokensResult({
  required final pulumi.Input<GetAccountTokensResultCondition> condition,

  /// The email address of the user who created the token at the time of
  /// creation. Only present for Account Owned API Tokens when a creator email
  /// was available.
  required final pulumi.Input<String> creatorEmailAtCreation,

  /// The expiration time on or after which the JWT MUST NOT be accepted for processing.
  required final pulumi.Input<String> expiresOn,

  /// Token identifier tag.
  required final pulumi.Input<String> id,

  /// The time on which the token was created.
  required final pulumi.Input<String> issuedOn,

  /// Last time the token was used.
  required final pulumi.Input<String> lastUsedOn,

  /// Last time the token was modified.
  required final pulumi.Input<String> modifiedOn,

  /// Token name.
  required final pulumi.Input<String> name,

  /// The time before which the token MUST NOT be accepted for processing.
  required final pulumi.Input<String> notBefore,

  /// List of access policies assigned to the token.
  required final pulumi.Input<List<GetAccountTokensResultPolicy>> policies,

  /// The identifier of the service that provisioned the token. For an
  /// OAuth-provisioned token, this is the OAuth client identifier. Present
  /// when `provisionerType` is present and null when the identifier is
  /// unavailable.
  required final pulumi.Input<String> provisionerId,

  /// The type of service that provisioned the token. Only present for
  /// provisioned Account Owned API Tokens.
  required final pulumi.Input<String> provisionerType,

  /// Status of the token.
  /// Available values: "active", "disabled", "expired".
  required final pulumi.Input<String> status,

  /// The prefix of the token value, before the first underscore. Use it with
  /// `tokenSuffix` to identify a token. Only present for tokens created or
  /// rolled after this field was added.
  required final pulumi.Input<String> tokenPrefix,

  /// The last 4 characters of the token value. Use it with `tokenPrefix` to
  /// identify a token. It is not unique. Only present for tokens created or
  /// rolled after this field was added.
  required final pulumi.Input<String> tokenSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            GetAccountTokensResultCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'creatorEmailAtCreation': creatorEmailAtCreation,
      'expiresOn': expiresOn,
      'id': id,
      'issuedOn': issuedOn,
      'lastUsedOn': lastUsedOn,
      'modifiedOn': modifiedOn,
      'name': name,
      'notBefore': notBefore,
      'policies':
          pulumi.Input.mapInputValue<
            List<GetAccountTokensResultPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountTokensResultPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisionerId': provisionerId,
      'provisionerType': provisionerType,
      'status': status,
      'tokenPrefix': tokenPrefix,
      'tokenSuffix': tokenSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GetAccountTokensResultCondition.fromMap,
      ),
      creatorEmailAtCreation: pulumi.decodeInput(
        map['creatorEmailAtCreation'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issuedOn: pulumi.decodeInput(map['issuedOn'], pulumi.decodeString),
      lastUsedOn: pulumi.decodeInput(map['lastUsedOn'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      notBefore: pulumi.decodeInput(map['notBefore'], pulumi.decodeString),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountTokensResultPolicy.fromMap,
        ),
      ),
      provisionerId: pulumi.decodeInput(
        map['provisionerId'],
        pulumi.decodeString,
      ),
      provisionerType: pulumi.decodeInput(
        map['provisionerType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tokenPrefix: pulumi.decodeInput(map['tokenPrefix'], pulumi.decodeString),
      tokenSuffix: pulumi.decodeInput(map['tokenSuffix'], pulumi.decodeString),
    );
  }
}
