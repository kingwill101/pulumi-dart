// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_access_policy_conditions_users_excluded_guests_or_external_user.dart';
import 'conditional_access_policy_conditions_users_included_guests_or_external_user.dart';

class const ConditionalAccessPolicyConditionsUsers({
  /// A list of group IDs excluded from scope of policy.
  final pulumi.Input<List<String>?>? excludedGroups,

  /// A `guestsOrExternalUsers` block as documented below, which specifies internal guests and external users excluded from scope of policy.
  final pulumi.Input<
    List<ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUser>?
  >?
  excludedGuestsOrExternalUsers,

  /// A list of role template IDs excluded from scope of policy.
  final pulumi.Input<List<String>?>? excludedRoles,

  /// A list of user IDs excluded from scope of policy and/or `GuestsOrExternalUsers`.
  final pulumi.Input<List<String>?>? excludedUsers,

  /// A list of group IDs in scope of policy unless explicitly excluded.
  final pulumi.Input<List<String>?>? includedGroups,

  /// A `guestsOrExternalUsers` block as documented below, which specifies internal guests and external users in scope of policy.
  final pulumi.Input<
    List<ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUser>?
  >?
  includedGuestsOrExternalUsers,

  /// A list of role template IDs in scope of policy unless explicitly excluded.
  final pulumi.Input<List<String>?>? includedRoles,

  /// A list of user IDs in scope of policy unless explicitly excluded, or `None` or `All` or `GuestsOrExternalUsers`.
  ///
  /// &gt; At least one of `includedGroups`, `includedGuestsOrExternalUsers`, `includedRoles` or `includedUsers` must be specified.
  final pulumi.Input<List<String>?>? includedUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedGroups': ?excludedGroups,
      'excludedGuestsOrExternalUsers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUser
            >,
            List<Map<String, dynamic>>
          >(
            excludedGuestsOrExternalUsers,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUser,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludedRoles': ?excludedRoles,
      'excludedUsers': ?excludedUsers,
      'includedGroups': ?includedGroups,
      'includedGuestsOrExternalUsers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUser
            >,
            List<Map<String, dynamic>>
          >(
            includedGuestsOrExternalUsers,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUser,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedRoles': ?includedRoles,
      'includedUsers': ?includedUsers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedGroups: pulumi.decodeOptionalInput(
        map['excludedGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedGuestsOrExternalUsers: pulumi.decodeOptionalInput(
        map['excludedGuestsOrExternalUsers'],
        (value) => pulumi.decodeObjectList(
          value,
          ConditionalAccessPolicyConditionsUsersExcludedGuestsOrExternalUser
              .fromMap,
        ),
      ),
      excludedRoles: pulumi.decodeOptionalInput(
        map['excludedRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedUsers: pulumi.decodeOptionalInput(
        map['excludedUsers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedGroups: pulumi.decodeOptionalInput(
        map['includedGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedGuestsOrExternalUsers: pulumi.decodeOptionalInput(
        map['includedGuestsOrExternalUsers'],
        (value) => pulumi.decodeObjectList(
          value,
          ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUser
              .fromMap,
        ),
      ),
      includedRoles: pulumi.decodeOptionalInput(
        map['includedRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedUsers: pulumi.decodeOptionalInput(
        map['includedUsers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
