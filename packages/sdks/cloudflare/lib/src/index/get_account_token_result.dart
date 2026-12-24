// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_token_condition.dart';
import 'get_account_token_filter.dart';
import 'get_account_token_policy.dart';

/// Result data returned by getAccountToken.
class const GetAccountTokenResult({
  /// Account identifier tag.
  final String? accountId,
  final GetAccountTokenCondition? condition,

  /// The email address of the user who created the token at the time of
  /// creation. Only present for Account Owned API Tokens when a creator email
  /// was available.
  final String? creatorEmailAtCreation,

  /// The expiration time on or after which the JWT MUST NOT be accepted for processing.
  final String? expiresOn,
  final GetAccountTokenFilter? filter,

  /// Token identifier tag.
  final String? id,

  /// The time on which the token was created.
  final String? issuedOn,

  /// Last time the token was used.
  final String? lastUsedOn,

  /// Last time the token was modified.
  final String? modifiedOn,

  /// Token name.
  final String? name,

  /// The time before which the token MUST NOT be accepted for processing.
  final String? notBefore,

  /// List of access policies assigned to the token.
  final List<GetAccountTokenPolicy>? policies,

  /// The identifier of the service that provisioned the token. For an
  /// OAuth-provisioned token, this is the OAuth client identifier. Present
  /// when `provisionerType` is present and null when the identifier is
  /// unavailable.
  final String? provisionerId,

  /// The type of service that provisioned the token. Only present for
  /// provisioned Account Owned API Tokens.
  final String? provisionerType,

  /// Status of the token.
  /// Available values: "active", "disabled", "expired".
  final String? status,

  /// Token identifier tag.
  final String? tokenId,

  /// The prefix of the token value, before the first underscore. Use it with
  /// `tokenSuffix` to identify a token. Only present for tokens created or
  /// rolled after this field was added.
  final String? tokenPrefix,

  /// The last 4 characters of the token value. Use it with `tokenPrefix` to
  /// identify a token. It is not unique. Only present for tokens created or
  /// rolled after this field was added.
  final String? tokenSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'condition': ?condition?.toMap(),
      'creatorEmailAtCreation': ?creatorEmailAtCreation,
      'expiresOn': ?expiresOn,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'issuedOn': ?issuedOn,
      'lastUsedOn': ?lastUsedOn,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'notBefore': ?notBefore,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountTokenPolicy, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisionerId': ?provisionerId,
      'provisionerType': ?provisionerType,
      'status': ?status,
      'tokenId': ?tokenId,
      'tokenPrefix': ?tokenPrefix,
      'tokenSuffix': ?tokenSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      condition: pulumi.decodeNullableObject(
        map['condition'],
        GetAccountTokenCondition.fromMap,
      ),
      creatorEmailAtCreation: pulumi.decodeOptional(
        map['creatorEmailAtCreation'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAccountTokenFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issuedOn: pulumi.decodeOptional(map['issuedOn'], pulumi.decodeString),
      lastUsedOn: pulumi.decodeOptional(map['lastUsedOn'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notBefore: pulumi.decodeOptional(map['notBefore'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountTokenPolicy.fromMap),
      ),
      provisionerId: pulumi.decodeOptional(
        map['provisionerId'],
        pulumi.decodeString,
      ),
      provisionerType: pulumi.decodeOptional(
        map['provisionerType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tokenId: pulumi.decodeOptional(map['tokenId'], pulumi.decodeString),
      tokenPrefix: pulumi.decodeOptional(
        map['tokenPrefix'],
        pulumi.decodeString,
      ),
      tokenSuffix: pulumi.decodeOptional(
        map['tokenSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
