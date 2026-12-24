// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_action_authenticate_cognito.dart';
import 'get_listener_rule_action_authenticate_oidc.dart';
import 'get_listener_rule_action_fixed_response.dart';
import 'get_listener_rule_action_forward.dart';
import 'get_listener_rule_action_jwt_validation.dart';
import 'get_listener_rule_action_redirect.dart';

class const GetListenerRuleAction({
  /// An action to authenticate using Amazon Cognito.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleActionAuthenticateCognito>?>?
  authenticateCognitos,

  /// An action to authenticate using OIDC.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleActionAuthenticateOidc>?>?
  authenticateOidcs,

  /// An action to return a fixed response.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleActionFixedResponse>?>? fixedResponses,

  /// An action to forward the request.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleActionForward>?>? forwards,

  /// An action to validate using JWT.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleActionJwtValidation>?>? jwtValidations,

  /// The evaluation order of the action.
  required final pulumi.Input<int> order,

  /// An action to redirect the request.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleActionRedirect>?>? redirects,

  /// Type of transform.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticateCognitos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionAuthenticateCognito>,
            List<Map<String, dynamic>>
          >(
            authenticateCognitos,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionAuthenticateCognito,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authenticateOidcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionAuthenticateOidc>,
            List<Map<String, dynamic>>
          >(
            authenticateOidcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionAuthenticateOidc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fixedResponses':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionFixedResponse>,
            List<Map<String, dynamic>>
          >(
            fixedResponses,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionFixedResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forwards':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionForward>,
            List<Map<String, dynamic>>
          >(
            forwards,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionForward,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jwtValidations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionJwtValidation>,
            List<Map<String, dynamic>>
          >(
            jwtValidations,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionJwtValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'order': order,
      'redirects':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionRedirect>,
            List<Map<String, dynamic>>
          >(
            redirects,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionRedirect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticateCognitos: pulumi.decodeOptionalInput(
        map['authenticateCognitos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleActionAuthenticateCognito.fromMap,
        ),
      ),
      authenticateOidcs: pulumi.decodeOptionalInput(
        map['authenticateOidcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleActionAuthenticateOidc.fromMap,
        ),
      ),
      fixedResponses: pulumi.decodeOptionalInput(
        map['fixedResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleActionFixedResponse.fromMap,
        ),
      ),
      forwards: pulumi.decodeOptionalInput(
        map['forwards'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleActionForward.fromMap,
        ),
      ),
      jwtValidations: pulumi.decodeOptionalInput(
        map['jwtValidations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleActionJwtValidation.fromMap,
        ),
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      redirects: pulumi.decodeOptionalInput(
        map['redirects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleActionRedirect.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
