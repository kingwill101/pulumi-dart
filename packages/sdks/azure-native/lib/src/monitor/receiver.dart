// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'otlp_receiver.dart';
import 'syslog_receiver.dart';
import 'udp_receiver.dart';

/// Receiver Info.
class const Receiver({
  /// The name of receiver.
  required final pulumi.Input<String> name,

  /// OTLP receiver configurations. This field is mandatory for OTLP and pipelineGroup receivers.
  final pulumi.Input<OtlpReceiver?>? otlp,

  /// Syslog configurations. This field is mandatory for syslog type receivers.
  final pulumi.Input<SyslogReceiver?>? syslog,

  /// The type of receiver.
  required final pulumi.Input<dynamic> type,

  /// UDP receiver configurations. This field is mandatory for UDP receivers.
  final pulumi.Input<UdpReceiver?>? udp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'otlp':
          ?pulumi.Input.mapOptionalInputValue<
            OtlpReceiver,
            Map<String, dynamic>
          >(otlp, (value) => value.toMap()),
      'syslog':
          ?pulumi.Input.mapOptionalInputValue<
            SyslogReceiver,
            Map<String, dynamic>
          >(syslog, (value) => value.toMap()),
      'type': type,
      'udp':
          ?pulumi.Input.mapOptionalInputValue<
            UdpReceiver,
            Map<String, dynamic>
          >(udp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      otlp: pulumi.decodeOptionalObjectInput(map['otlp'], OtlpReceiver.fromMap),
      syslog: pulumi.decodeOptionalObjectInput(
        map['syslog'],
        SyslogReceiver.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
      udp: pulumi.decodeOptionalObjectInput(map['udp'], UdpReceiver.fromMap),
    );
  }
}
