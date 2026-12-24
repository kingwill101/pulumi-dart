// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkNetworkFunctionGroupSegment({
  /// List of segments associated with the `send-to` action.
  required final pulumi.Input<List<String>> sendTos,

  /// List of segments associated with the `send-via` action.
  required final pulumi.Input<List<String>> sendVias,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sendTos': sendTos, 'sendVias': sendVias};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sendTos: pulumi.decodeInput(
        map['sendTos'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sendVias: pulumi.decodeInput(
        map['sendVias'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
