// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_custom_rule.dart';
import 'firewall_policy_managed_rule.dart';

/// Input properties used for looking up and filtering FirewallPolicy resources.
class const FirewallPolicyState({
  /// If a `customRule` block's action type is `block`, this is the response body. The body must be specified in base64 encoding.
  final pulumi.Input<String?>? customBlockResponseBody,

  /// If a `customRule` block's action type is `block`, this is the response status code. Possible values are `200`, `403`, `405`, `406`, or `429`.
  final pulumi.Input<int?>? customBlockResponseStatusCode,

  /// One or more `customRule` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyCustomRule>?>? customRules,

  /// Is the policy a enabled state or disabled state. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The Frontend Endpoints associated with this Front Door Web Application Firewall policy.
  final pulumi.Input<List<String>?>? frontendEndpointIds,

  /// The Azure Region where this Front Door Firewall Policy exists.
  final pulumi.Input<String?>? location,

  /// One or more `managedRule` blocks as defined below.
  final pulumi.Input<List<FirewallPolicyManagedRule>?>? managedRules,

  /// The firewall policy mode. Possible values are `Detection`, `Prevention`. Defaults to `Prevention`.
  final pulumi.Input<String?>? mode,

  /// The name of the policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// If action type is redirect, this field represents redirect URL for the client.
  final pulumi.Input<String?>? redirectUrl,

  /// The name of the resource group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the Web Application Firewall Policy.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customBlockResponseBody': ?customBlockResponseBody,
      'customBlockResponseStatusCode': ?customBlockResponseStatusCode,
      'customRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyCustomRule>,
            List<Map<String, dynamic>>
          >(
            customRules,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyCustomRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'frontendEndpointIds': ?frontendEndpointIds,
      'location': ?location,
      'managedRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyManagedRule>,
            List<Map<String, dynamic>>
          >(
            managedRules,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyManagedRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': ?mode,
      'name': ?name,
      'redirectUrl': ?redirectUrl,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customBlockResponseBody: pulumi.decodeOptionalInput(
        map['customBlockResponseBody'],
        pulumi.decodeString,
      ),
      customBlockResponseStatusCode: pulumi.decodeOptionalInput(
        map['customBlockResponseStatusCode'],
        pulumi.decodeInt,
      ),
      customRules: pulumi.decodeOptionalInput(
        map['customRules'],
        (value) =>
            pulumi.decodeObjectList(value, FirewallPolicyCustomRule.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      frontendEndpointIds: pulumi.decodeOptionalInput(
        map['frontendEndpointIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedRules: pulumi.decodeOptionalInput(
        map['managedRules'],
        (value) =>
            pulumi.decodeObjectList(value, FirewallPolicyManagedRule.fromMap),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
