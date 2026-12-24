// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueueOutboundCallerConfig({
  /// Specifies the caller ID name.
  final pulumi.Input<String?>? outboundCallerIdName,

  /// Specifies the caller ID number.
  final pulumi.Input<String?>? outboundCallerIdNumberId,

  /// Specifies outbound whisper flow to be used during an outbound call.
  final pulumi.Input<String?>? outboundFlowId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outboundCallerIdName': ?outboundCallerIdName,
      'outboundCallerIdNumberId': ?outboundCallerIdNumberId,
      'outboundFlowId': ?outboundFlowId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outboundCallerIdName: pulumi.decodeOptionalInput(
        map['outboundCallerIdName'],
        pulumi.decodeString,
      ),
      outboundCallerIdNumberId: pulumi.decodeOptionalInput(
        map['outboundCallerIdNumberId'],
        pulumi.decodeString,
      ),
      outboundFlowId: pulumi.decodeOptionalInput(
        map['outboundFlowId'],
        pulumi.decodeString,
      ),
    );
  }
}
