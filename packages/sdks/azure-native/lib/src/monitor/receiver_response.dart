// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'otlp_receiver_response.dart';
import 'syslog_receiver_response.dart';
import 'udp_receiver_response.dart';

/// Receiver Info.
class const ReceiverResponse({
  /// The name of receiver.
  required final pulumi.Input<String> name,

  /// OTLP receiver configurations. This field is mandatory for OTLP and pipelineGroup receivers.
  final pulumi.Input<OtlpReceiverResponse?>? otlp,

  /// Syslog configurations. This field is mandatory for syslog type receivers.
  final pulumi.Input<SyslogReceiverResponse?>? syslog,

  /// The type of receiver.
  required final pulumi.Input<String> type,

  /// UDP receiver configurations. This field is mandatory for UDP receivers.
  final pulumi.Input<UdpReceiverResponse?>? udp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'otlp':
          ?pulumi.Input.mapOptionalInputValue<
            OtlpReceiverResponse,
            Map<String, dynamic>
          >(otlp, (value) => value.toMap()),
      'syslog':
          ?pulumi.Input.mapOptionalInputValue<
            SyslogReceiverResponse,
            Map<String, dynamic>
          >(syslog, (value) => value.toMap()),
      'type': type,
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            UdpReceiverResponse,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      otlp: pulumi.decodeOptionalObjectInput(
        map['otlp'],
        OtlpReceiverResponse.fromMap,
      ),
      syslog: pulumi.decodeOptionalObjectInput(
        map['syslog'],
        SyslogReceiverResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      udp: pulumi.decodeOptionalObjectInput(
        map['udp'],
        UdpReceiverResponse.fromMap,
      ),
    );
  }
}
