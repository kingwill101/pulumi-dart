// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_access_policy_conditions_users_included_guests_or_external_user_external_tenant.dart';

class const ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUser({
  /// An `externalTenants` block as documented below, which specifies external tenants in a policy scope.
  final pulumi.Input<
    List<
      ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenant
    >?
  >?
  externalTenants,

  /// A list of guest or external user types. Possible values are: `b2bCollaborationGuest`, `b2bCollaborationMember`, `b2bDirectConnectUser`, `internalGuest`, `none`, `otherExternalUser`, `serviceProvider`, `unknownFutureValue`.
  required final pulumi.Input<List<String>> guestOrExternalUserTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalTenants':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenant
            >,
            List<Map<String, dynamic>>
          >(
            externalTenants,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'guestOrExternalUserTypes': guestOrExternalUserTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalTenants: pulumi.decodeOptionalInput(
        map['externalTenants'],
        (value) => pulumi.decodeObjectList(
          value,
          ConditionalAccessPolicyConditionsUsersIncludedGuestsOrExternalUserExternalTenant
              .fromMap,
        ),
      ),
      guestOrExternalUserTypes: pulumi.decodeInput(
        map['guestOrExternalUserTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
