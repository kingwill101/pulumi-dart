// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'admin_account_admin_scope_firewall_type_scope.dart';
import 'admin_account_admin_scope_scope_filter.dart';

class const AdminAccountAdminScope({
  /// Firewall types that the administrator can create and manage. See `firewallTypeScope` Block below.
  final pulumi.Input<AdminAccountAdminScopeFirewallTypeScope?>?
  firewallTypeScope,

  /// Accounts and OUs that are in the administrator's scope. See `scopeFilter` Block below.
  final pulumi.Input<AdminAccountAdminScopeScopeFilter?>? scopeFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallTypeScope':
          ?pulumi.Input.mapOptionalInputValue<
            AdminAccountAdminScopeFirewallTypeScope,
            Map<String, dynamic>
          >(firewallTypeScope, (value) => value.toMap()),
      'scopeFilter':
          ?pulumi.Input.mapOptionalInputValue<
            AdminAccountAdminScopeScopeFilter,
            Map<String, dynamic>
          >(scopeFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallTypeScope: pulumi.decodeOptionalObjectInput(
        map['firewallTypeScope'],
        AdminAccountAdminScopeFirewallTypeScope.fromMap,
      ),
      scopeFilter: pulumi.decodeOptionalObjectInput(
        map['scopeFilter'],
        AdminAccountAdminScopeScopeFilter.fromMap,
      ),
    );
  }
}
