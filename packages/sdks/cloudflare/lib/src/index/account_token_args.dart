// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_token_condition.dart';
import 'account_token_policy.dart';

/// {@template pulumi_index_account_token_account_token_args_doc}
/// The set of arguments for AccountToken.
/// {@endtemplate}
/// {@macro pulumi_index_account_token_account_token_args_doc}
class const AccountTokenArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<AccountTokenCondition?>? condition,

  /// The expiration time on or after which the JWT MUST NOT be accepted for processing.
  final pulumi.Input<String?>? expiresOn,

  /// Token name.
  required final pulumi.Input<String> name,

  /// The time before which the token MUST NOT be accepted for processing.
  final pulumi.Input<String?>? notBefore,

  /// List of access policies assigned to the token.
  required final pulumi.Input<List<AccountTokenPolicy>> policies,

  /// Status of the token.
  /// Available values: "active", "disabled", "expired".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            AccountTokenCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'expiresOn': ?expiresOn,
      'name': name,
      'notBefore': ?notBefore,
      'policies':
          pulumi.Input.mapInputValue<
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
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        AccountTokenCondition.fromMap,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, AccountTokenPolicy.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
