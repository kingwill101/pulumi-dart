// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_tenant_scopes_response.dart';

/// Scope of Network Manager.
class const NetworkManagerPropertiesResponseNetworkManagerScopes({
  /// List of cross tenant scopes.
  required final pulumi.Input<List<CrossTenantScopesResponse>>
  crossTenantScopes,

  /// List of management groups.
  final pulumi.Input<List<String>?>? managementGroups,

  /// List of subscriptions.
  final pulumi.Input<List<String>?>? subscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossTenantScopes':
          pulumi.Input.mapInputValue<
            List<CrossTenantScopesResponse>,
            List<Map<String, dynamic>>
          >(
            crossTenantScopes,
            (value) =>
                pulumi.Input.encodeList<
                  CrossTenantScopesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managementGroups': ?managementGroups,
      'subscriptions': ?subscriptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossTenantScopes: pulumi.decodeInput(
        map['crossTenantScopes'],
        (value) =>
            pulumi.decodeObjectList(value, CrossTenantScopesResponse.fromMap),
      ),
      managementGroups: pulumi.decodeOptionalInput(
        map['managementGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
