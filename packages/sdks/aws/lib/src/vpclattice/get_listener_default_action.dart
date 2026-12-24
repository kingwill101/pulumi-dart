// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_default_action_fixed_response.dart';
import 'get_listener_default_action_forward.dart';

class const GetListenerDefaultAction({
  /// Fixed response action. See `fixedResponse` Block below.
  required final pulumi.Input<List<GetListenerDefaultActionFixedResponse>>
  fixedResponses,

  /// Forward action. See `forward` Block below.
  required final pulumi.Input<List<GetListenerDefaultActionForward>> forwards,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
