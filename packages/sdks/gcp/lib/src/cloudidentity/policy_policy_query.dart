// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyPolicyQuery({
  /// The group that the query applies to.
  final pulumi.Input<String?>? group,

  /// The OrgUnit the query applies to, in the format `orgUnits/{org_unit_id}`.
  /// `{org_unit_id}` is the obfuscated org unit ID, the same value the Admin SDK
  /// Directory API returns as `orgUnitId` without its `id:` prefix. Org unit paths
  /// and display names are not resolved and are rejected for most settings.
  /// For detector settings (`settings/detector.*`), the API ignores this value and
  /// always applies the policy to, and returns, the customer's root org unit, so any
  /// other value produces a diff; set it to the root org unit's ID.
  required final pulumi.Input<String> orgUnit,

  /// The CEL query that defines which entities the Policy applies to.
  final pulumi.Input<String?>? query,

  /// (Output)
  /// Decimal sort order of this PolicyQuery.
  final pulumi.Input<int?>? sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'orgUnit': orgUnit,
      'query': ?query,
      'sortOrder': ?sortOrder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      orgUnit: pulumi.decodeInput(map['orgUnit'], pulumi.decodeString),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      sortOrder: pulumi.decodeOptionalInput(map['sortOrder'], pulumi.decodeInt),
    );
  }
}
