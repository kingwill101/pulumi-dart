// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_policy_action.dart';
import 'rule.dart';

/// {@template pulumi_networksecurity_v1_authorization_policy_args_doc}
/// The set of arguments for AuthorizationPolicy.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1_authorization_policy_args_doc}
class const AuthorizationPolicyArgs({
  /// The action to take when a rule match is found. Possible values are "ALLOW" or "DENY".
  required final pulumi.Input<AuthorizationPolicyAction> action,

  /// Required. Short name of the AuthorizationPolicy resource to be created. This value should be 1-63 characters long, containing only letters, numbers, hyphens, and underscores, and should not start with a number. E.g. "authz_policy".
  required final pulumi.Input<String> authorizationPolicyId,

  /// Optional. Free-text description of the resource.
  final pulumi.Input<String?>? description,

  /// Optional. Set of label tags associated with the AuthorizationPolicy resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Name of the AuthorizationPolicy resource. It matches pattern `projects/{project}/locations/{location}/authorizationPolicies/`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. List of rules to match. Note that at least one of the rules must match in order for the action specified in the 'action' field to be taken. A rule is a match if there is a matching source and destination. If left blank, the action specified in the `action` field will be applied on every request.
  final pulumi.Input<List<Rule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': pulumi.Input.mapInputValue<AuthorizationPolicyAction, String>(
        action,
        (value) => value.wireValue,
      ),
      'authorizationPolicyId': authorizationPolicyId,
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<Rule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) => pulumi.Input.encodeList<Rule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumInput(
        map['action'],
        AuthorizationPolicyAction.fromValue,
      ),
      authorizationPolicyId: pulumi.decodeInput(
        map['authorizationPolicyId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, Rule.fromMap),
      ),
    );
  }
}
