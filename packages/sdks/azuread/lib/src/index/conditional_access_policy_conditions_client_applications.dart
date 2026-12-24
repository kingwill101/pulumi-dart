// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_access_policy_conditions_client_applications_filter.dart';

class const ConditionalAccessPolicyConditionsClientApplications({
  /// A list of service principal IDs explicitly excluded in the policy.
  final pulumi.Input<List<String>?>? excludedServicePrincipals,

  /// A `filter` block as documented below.
  ///
  /// &gt; **Note:** Specifying `filter` requires the `Attribute Definition Reader` role, this is not included in the `Global Administrator` or other administrator roles and must be separately assigned.
  final pulumi.Input<
    ConditionalAccessPolicyConditionsClientApplicationsFilter?
  >?
  filter,

  /// A list of service principal IDs explicitly included in the policy. Can be set to `ServicePrincipalsInMyTenant` to include all service principals. This is mandatory value when at least one `excludedServicePrincipals` is set.
  final pulumi.Input<List<String>?>? includedServicePrincipals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedServicePrincipals': ?excludedServicePrincipals,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyConditionsClientApplicationsFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'includedServicePrincipals': ?includedServicePrincipals,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedServicePrincipals: pulumi.decodeOptionalInput(
        map['excludedServicePrincipals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ConditionalAccessPolicyConditionsClientApplicationsFilter.fromMap,
      ),
      includedServicePrincipals: pulumi.decodeOptionalInput(
        map['includedServicePrincipals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
