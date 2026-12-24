// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'admin_account_admin_scope_scope_filter_exclude_only.dart';
import 'admin_account_admin_scope_scope_filter_include_only.dart';

class const AdminAccountAdminScopeScopeFilter({
  /// Accounts and OUs to exclude from the administrator's scope; everything else is in scope. See `excludeOnly` Block below.
  final pulumi.Input<AdminAccountAdminScopeScopeFilterExcludeOnly?>?
  excludeOnly,

  /// Whether to include all accounts and OUs of the organization in scope. Must be `true` if set.
  final pulumi.Input<bool?>? includeAll,

  /// Only the specified accounts and OUs are in the administrator's scope. See `includeOnly` Block below.
  final pulumi.Input<AdminAccountAdminScopeScopeFilterIncludeOnly?>?
  includeOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeOnly':
          ?pulumi.Input.mapOptionalInputValue<
            AdminAccountAdminScopeScopeFilterExcludeOnly,
            Map<String, dynamic>
          >(excludeOnly, (value) => value.toMap()),
      'includeAll': ?includeAll,
      'includeOnly':
          ?pulumi.Input.mapOptionalInputValue<
            AdminAccountAdminScopeScopeFilterIncludeOnly,
            Map<String, dynamic>
          >(includeOnly, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeOnly: pulumi.decodeOptionalObjectInput(
        map['excludeOnly'],
        AdminAccountAdminScopeScopeFilterExcludeOnly.fromMap,
      ),
      includeAll: pulumi.decodeOptionalInput(
        map['includeAll'],
        pulumi.decodeBool,
      ),
      includeOnly: pulumi.decodeOptionalObjectInput(
        map['includeOnly'],
        AdminAccountAdminScopeScopeFilterIncludeOnly.fromMap,
      ),
    );
  }
}
