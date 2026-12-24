// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetQueueOutboundCallerConfig({
  /// Specifies the caller ID name.
  required final pulumi.Input<String> outboundCallerIdName,

  /// Specifies the caller ID number.
  required final pulumi.Input<String> outboundCallerIdNumberId,

  /// Outbound whisper flow to be used during an outbound call.
  required final pulumi.Input<String> outboundFlowId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outboundCallerIdName': outboundCallerIdName,
      'outboundCallerIdNumberId': outboundCallerIdNumberId,
      'outboundFlowId': outboundFlowId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outboundCallerIdName: pulumi.decodeInput(
        map['outboundCallerIdName'],
        pulumi.decodeString,
      ),
      outboundCallerIdNumberId: pulumi.decodeInput(
        map['outboundCallerIdNumberId'],
        pulumi.decodeString,
      ),
      outboundFlowId: pulumi.decodeInput(
        map['outboundFlowId'],
        pulumi.decodeString,
      ),
    );
  }
}
