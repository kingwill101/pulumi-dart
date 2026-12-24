// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_by_tenant_response.dart';
import 'subscription_policies_response.dart';

/// Subscription information.
class const SubscriptionResponse({
  /// The authorization source of the request.
  final pulumi.Input<String?>? authorizationSource,

  /// The subscription display name.
  final pulumi.Input<String?>? displayName,

  /// The fully qualified ID for the subscription.
  final pulumi.Input<String?>? id,

  /// An array containing the tenants managing the subscription.
  final pulumi.Input<List<ManagedByTenantResponse>?>? managedByTenants,

  /// The subscription state. Possible values are Enabled, Warned, PastDue, Disabled, and Deleted.
  final pulumi.Input<String?>? state,

  /// The subscription ID.
  final pulumi.Input<String?>? subscriptionId,

  /// The subscription policies.
  final pulumi.Input<SubscriptionPoliciesResponse?>? subscriptionPolicies,

  /// The tags attached to the subscription.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The subscription tenant ID.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationSource': ?authorizationSource,
      'displayName': ?displayName,
      'id': ?id,
      'managedByTenants':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedByTenantResponse>,
            List<Map<String, dynamic>>
          >(
            managedByTenants,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedByTenantResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'subscriptionId': ?subscriptionId,
      'subscriptionPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionPoliciesResponse,
            Map<String, dynamic>
          >(subscriptionPolicies, (value) => value.toMap()),
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationSource: pulumi.decodeOptionalInput(
        map['authorizationSource'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      managedByTenants: pulumi.decodeOptionalInput(
        map['managedByTenants'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedByTenantResponse.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      subscriptionPolicies: pulumi.decodeOptionalObjectInput(
        map['subscriptionPolicies'],
        SubscriptionPoliciesResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
