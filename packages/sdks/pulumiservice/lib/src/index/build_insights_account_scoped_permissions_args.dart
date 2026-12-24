// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_build_insights_account_scoped_permissions_args_doc}
/// Arguments for buildInsightsAccountScopedPermissions.
/// {@endtemplate}
/// {@macro pulumi_index_build_insights_account_scoped_permissions_args_doc}
class const BuildInsightsAccountScopedPermissionsArgs({
  /// The target insights account's identifier. Use the `insightsAccountId` output of an `InsightsAccount` resource or the `getInsightsAccount` data source.
  required final pulumi.Input<String> insightsAccountId,

  /// The set of `insights-account:*` scopes to grant on the target account. Discover valid scope names via the `getOrganizationRoleScopes` data source.
  required final pulumi.Input<List<String>> permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insightsAccountId': insightsAccountId,
      'permissions': permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insightsAccountId: pulumi.decodeInput(
        map['insightsAccountId'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
