// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_default_action_authenticate_cognito.dart';
import 'get_listener_default_action_authenticate_oidc.dart';
import 'get_listener_default_action_fixed_response.dart';
import 'get_listener_default_action_forward.dart';
import 'get_listener_default_action_jwt_validation.dart';
import 'get_listener_default_action_redirect.dart';

class const GetListenerDefaultAction({
  required final pulumi.Input<List<GetListenerDefaultActionAuthenticateCognito>>
  authenticateCognitos,
  required final pulumi.Input<List<GetListenerDefaultActionAuthenticateOidc>>
  authenticateOidcs,
  required final pulumi.Input<List<GetListenerDefaultActionFixedResponse>>
  fixedResponses,
  required final pulumi.Input<List<GetListenerDefaultActionForward>> forwards,
  required final pulumi.Input<List<GetListenerDefaultActionJwtValidation>>
  jwtValidations,
  required final pulumi.Input<int> order,
  required final pulumi.Input<List<GetListenerDefaultActionRedirect>> redirects,
  required final pulumi.Input<String> targetGroupArn,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticateCognitos':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionAuthenticateCognito>,
            List<Map<String, dynamic>>
          >(
            authenticateCognitos,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionAuthenticateCognito,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authenticateOidcs':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionAuthenticateOidc>,
            List<Map<String, dynamic>>
          >(
            authenticateOidcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionAuthenticateOidc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fixedResponses':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionFixedResponse>,
            List<Map<String, dynamic>>
          >(
            fixedResponses,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionFixedResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forwards':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionForward>,
            List<Map<String, dynamic>>
          >(
            forwards,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionForward,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jwtValidations':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionJwtValidation>,
            List<Map<String, dynamic>>
          >(
            jwtValidations,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionJwtValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'order': order,
      'redirects':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionRedirect>,
            List<Map<String, dynamic>>
          >(
            redirects,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionRedirect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetGroupArn': targetGroupArn,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticateCognitos: pulumi.decodeInput(
        map['authenticateCognitos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionAuthenticateCognito.fromMap,
        ),
      ),
      authenticateOidcs: pulumi.decodeInput(
        map['authenticateOidcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionAuthenticateOidc.fromMap,
        ),
      ),
      fixedResponses: pulumi.decodeInput(
        map['fixedResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionFixedResponse.fromMap,
        ),
      ),
      forwards: pulumi.decodeInput(
        map['forwards'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionForward.fromMap,
        ),
      ),
      jwtValidations: pulumi.decodeInput(
        map['jwtValidations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionJwtValidation.fromMap,
        ),
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      redirects: pulumi.decodeInput(
        map['redirects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionRedirect.fromMap,
        ),
      ),
      targetGroupArn: pulumi.decodeInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
