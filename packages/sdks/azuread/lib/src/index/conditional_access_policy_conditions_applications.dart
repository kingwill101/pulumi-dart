// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_access_policy_conditions_applications_filter.dart';

class const ConditionalAccessPolicyConditionsApplications({
  /// A list of application IDs explicitly excluded from the policy. Can also be set to `Office365`.
  final pulumi.Input<List<String>?>? excludedApplications,

  /// A `filter` block as documented below.
  ///
  /// &gt; **Note:** Specifying `filter` requires the `Attribute Definition Reader` role, this is not included in the `Global Administrator` or other administrator roles and must be separately assigned.
  final pulumi.Input<ConditionalAccessPolicyConditionsApplicationsFilter?>?
  filter,

  /// A list of application IDs the policy applies to, unless explicitly excluded (in `excludedApplications`). Can also be set to `All`, `None` or `Office365`. Cannot be specified with `includedUserActions`. One of `includedApplications` or `includedUserActions` must be specified.
  final pulumi.Input<List<String>?>? includedApplications,

  /// A list of user actions to include. Supported values are `urn:user:registerdevice` and `urn:user:registersecurityinfo`. Cannot be specified with `includedApplications`. One of `includedApplications` or `includedUserActions` must be specified.
  final pulumi.Input<List<String>?>? includedUserActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedApplications': ?excludedApplications,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyConditionsApplicationsFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'includedApplications': ?includedApplications,
      'includedUserActions': ?includedUserActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedApplications: pulumi.decodeOptionalInput(
        map['excludedApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ConditionalAccessPolicyConditionsApplicationsFilter.fromMap,
      ),
      includedApplications: pulumi.decodeOptionalInput(
        map['includedApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedUserActions: pulumi.decodeOptionalInput(
        map['includedUserActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
