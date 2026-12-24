import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_statement_effect.dart';

/// The Statement element is the main element for a policy. This element is required. It can include multiple elements (see the subsequent sections in this page). The Statement element contains an array of individual statements.
class const PolicyStatement({
  /// Include a list of actions that the policy allows or denies. Required (either Action or NotAction)
  final pulumi.Input<dynamic>? action,

  /// Specify the circumstances under which the policy grants permission.
  final pulumi.Input<Map<String, dynamic>?>? condition,

  /// Indicate whether the policy allows or denies access.
  required final pulumi.Input<PolicyStatementEffect> effect,

  /// Include a list of actions that are not covered by this policy. Required (either Action or NotAction)
  final pulumi.Input<dynamic>? notAction,

  /// Indicate the account, user, role, or federated user to which this policy does not apply.
  final pulumi.Input<dynamic>? notPrincipal,

  /// A list of resources that are specifically excluded by this policy.
  final pulumi.Input<dynamic>? notResource,

  /// Indicate the account, user, role, or federated user to which you would like to allow or deny access. If you are creating a policy to attach to a user or role, you cannot include this element. The principal is implied as that user or role.
  final pulumi.Input<dynamic>? principal,

  /// A list of resources to which the actions apply.
  final pulumi.Input<dynamic>? resource,

  /// An optional statement ID to differentiate between your statements.
  final pulumi.Input<String?>? sid,
}) {
  /// Typed view of [action].
  pulumi.Output<pulumi.Union<String, List<String>>?>? get actionValue =>
      action?.toOutput().apply<pulumi.Union<String, List<String>>?>(
        (value) => switch (value) {
          null => null,
          String item => pulumi.Union<String, List<String>>.fromT0(item),
          List item => pulumi.Union<String, List<String>>.fromT1(
            pulumi.decodeList(item, pulumi.decodeString),
          ),
          _ => throw FormatException('Invalid value for action'),
        },
      );

  /// Typed view of [notAction].
  pulumi.Output<pulumi.Union<String, List<String>>?>? get notActionValue =>
      notAction?.toOutput().apply<pulumi.Union<String, List<String>>?>(
        (value) => switch (value) {
          null => null,
          String item => pulumi.Union<String, List<String>>.fromT0(item),
          List item => pulumi.Union<String, List<String>>.fromT1(
            pulumi.decodeList(item, pulumi.decodeString),
          ),
          _ => throw FormatException('Invalid value for notAction'),
        },
      );

  /// Typed view of [notResource].
  pulumi.Output<pulumi.Union<String, List<String>>?>? get notResourceValue =>
      notResource?.toOutput().apply<pulumi.Union<String, List<String>>?>(
        (value) => switch (value) {
          null => null,
          String item => pulumi.Union<String, List<String>>.fromT0(item),
          List item => pulumi.Union<String, List<String>>.fromT1(
            pulumi.decodeList(item, pulumi.decodeString),
          ),
          _ => throw FormatException('Invalid value for notResource'),
        },
      );

  /// Typed view of [resource].
  pulumi.Output<pulumi.Union<String, List<String>>?>? get resourceValue =>
      resource?.toOutput().apply<pulumi.Union<String, List<String>>?>(
        (value) => switch (value) {
          null => null,
          String item => pulumi.Union<String, List<String>>.fromT0(item),
          List item => pulumi.Union<String, List<String>>.fromT1(
            pulumi.decodeList(item, pulumi.decodeString),
          ),
          _ => throw FormatException('Invalid value for resource'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'Action': ?action,
      'Condition': ?condition,
      'Effect': pulumi.Input.mapInputValue<PolicyStatementEffect, String>(
        effect,
        (value) => value.wireValue,
      ),
      'NotAction': ?notAction,
      'NotPrincipal': ?notPrincipal,
      'NotResource': ?notResource,
      'Principal': ?principal,
      'Resource': ?resource,
      'Sid': ?sid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['Action'], (value) => value),
      condition: pulumi.decodeOptionalInput(
        map['Condition'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      effect: pulumi.decodeEnumInput(
        map['Effect'],
        PolicyStatementEffect.fromValue,
      ),
      notAction: pulumi.decodeOptionalInput(map['NotAction'], (value) => value),
      notPrincipal: pulumi.decodeOptionalInput(
        map['NotPrincipal'],
        (value) => value,
      ),
      notResource: pulumi.decodeOptionalInput(
        map['NotResource'],
        (value) => value,
      ),
      principal: pulumi.decodeOptionalInput(map['Principal'], (value) => value),
      resource: pulumi.decodeOptionalInput(map['Resource'], (value) => value),
      sid: pulumi.decodeOptionalInput(map['Sid'], pulumi.decodeString),
    );
  }
}
