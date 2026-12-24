// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_action_authenticate_cognito.dart';
import 'listener_rule_action_authenticate_oidc.dart';
import 'listener_rule_action_fixed_response.dart';
import 'listener_rule_action_forward.dart';
import 'listener_rule_action_jwt_validation.dart';
import 'listener_rule_action_redirect.dart';

class const ListenerRuleAction({
  /// Information for creating an authenticate action using Cognito. Required if `type` is `authenticate-cognito`.
  final pulumi.Input<ListenerRuleActionAuthenticateCognito?>?
  authenticateCognito,

  /// Information for creating an authenticate action using OIDC. Required if `type` is `authenticate-oidc`.
  final pulumi.Input<ListenerRuleActionAuthenticateOidc?>? authenticateOidc,

  /// Information for creating an action that returns a custom HTTP response. Required if `type` is `fixed-response`.
  final pulumi.Input<ListenerRuleActionFixedResponse?>? fixedResponse,

  /// Configuration block for creating an action that distributes requests among one or more target groups.
  /// Specify only if `type` is `forward`.
  /// Cannot be specified with `targetGroupArn`.
  final pulumi.Input<ListenerRuleActionForward?>? forward,

  /// Information for creating a JWT validation action. Required if `type` is `jwt-validation`.
  final pulumi.Input<ListenerRuleActionJwtValidation?>? jwtValidation,

  /// Order for the action.
  /// The action with the lowest value for order is performed first.
  /// Valid values are between `1` and `50000`.
  /// Defaults to the position in the list of actions.
  final pulumi.Input<int?>? order,

  /// Information for creating a redirect action. Required if `type` is `redirect`.
  final pulumi.Input<ListenerRuleActionRedirect?>? redirect,

  /// ARN of the Target Group to which to route traffic.
  /// Specify only if `type` is `forward` and you want to route to a single target group.
  /// To route to one or more target groups, use a `forward` block instead.
  /// Cannot be specified with `forward`.
  final pulumi.Input<String?>? targetGroupArn,

  /// The type of routing action. Valid values are `forward`, `redirect`, `fixed-response`, `authenticate-cognito`, `authenticate-oidc` and `jwt-validation`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticateCognito':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionAuthenticateCognito,
            Map<String, dynamic>
          >(authenticateCognito, (value) => value.toMap()),
      'authenticateOidc':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionAuthenticateOidc,
            Map<String, dynamic>
          >(authenticateOidc, (value) => value.toMap()),
      'fixedResponse':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionFixedResponse,
            Map<String, dynamic>
          >(fixedResponse, (value) => value.toMap()),
      'forward':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionForward,
            Map<String, dynamic>
          >(forward, (value) => value.toMap()),
      'jwtValidation':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionJwtValidation,
            Map<String, dynamic>
          >(jwtValidation, (value) => value.toMap()),
      'order': ?order,
      'redirect':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
      'targetGroupArn': ?targetGroupArn,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticateCognito: pulumi.decodeOptionalObjectInput(
        map['authenticateCognito'],
        ListenerRuleActionAuthenticateCognito.fromMap,
      ),
      authenticateOidc: pulumi.decodeOptionalObjectInput(
        map['authenticateOidc'],
        ListenerRuleActionAuthenticateOidc.fromMap,
      ),
      fixedResponse: pulumi.decodeOptionalObjectInput(
        map['fixedResponse'],
        ListenerRuleActionFixedResponse.fromMap,
      ),
      forward: pulumi.decodeOptionalObjectInput(
        map['forward'],
        ListenerRuleActionForward.fromMap,
      ),
      jwtValidation: pulumi.decodeOptionalObjectInput(
        map['jwtValidation'],
        ListenerRuleActionJwtValidation.fromMap,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      redirect: pulumi.decodeOptionalObjectInput(
        map['redirect'],
        ListenerRuleActionRedirect.fromMap,
      ),
      targetGroupArn: pulumi.decodeOptionalInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
