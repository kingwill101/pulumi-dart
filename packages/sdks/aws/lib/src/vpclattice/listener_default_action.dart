// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_default_action_fixed_response.dart';
import 'listener_default_action_forward.dart';

class const ListenerDefaultAction({
  /// Configuration block for returning a fixed response. See `fixedResponse` Block below.
  final pulumi.Input<ListenerDefaultActionFixedResponse?>? fixedResponse,

  /// Route requests to one or more target groups. See `forward` Block below.
  ///
  /// &gt; **NOTE:** You must specify exactly one of the following argument blocks: `fixedResponse` or `forward`.
  final pulumi.Input<List<ListenerDefaultActionForward>?>? forwards,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedResponse':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerDefaultActionFixedResponse,
            Map<String, dynamic>
          >(fixedResponse, (value) => value.toMap()),
      'forwards':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListenerDefaultActionForward>,
            List<Map<String, dynamic>>
          >(
            forwards,
            (value) =>
                pulumi.Input.encodeList<
                  ListenerDefaultActionForward,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedResponse: pulumi.decodeOptionalObjectInput(
        map['fixedResponse'],
        ListenerDefaultActionFixedResponse.fromMap,
      ),
      forwards: pulumi.decodeOptionalInput(
        map['forwards'],
        (value) => pulumi.decodeObjectList(
          value,
          ListenerDefaultActionForward.fromMap,
        ),
      ),
    );
  }
}
