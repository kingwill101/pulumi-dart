// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Application Insights component daily data volume cap
class const ApplicationInsightsComponentDataVolumeCap({
  /// Daily data volume cap in GB.
  final pulumi.Input<double?>? cap,

  /// Do not send a notification email when the daily data volume cap is met.
  final pulumi.Input<bool?>? stopSendNotificationWhenHitCap,

  /// Reserved, not used for now.
  final pulumi.Input<bool?>? stopSendNotificationWhenHitThreshold,

  /// Reserved, not used for now.
  final pulumi.Input<int?>? warningThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cap': ?cap,
      'stopSendNotificationWhenHitCap': ?stopSendNotificationWhenHitCap,
      'stopSendNotificationWhenHitThreshold':
          ?stopSendNotificationWhenHitThreshold,
      'warningThreshold': ?warningThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cap: pulumi.decodeOptionalInput(map['cap'], pulumi.decodeNumber),
      stopSendNotificationWhenHitCap: pulumi.decodeOptionalInput(
        map['stopSendNotificationWhenHitCap'],
        pulumi.decodeBool,
      ),
      stopSendNotificationWhenHitThreshold: pulumi.decodeOptionalInput(
        map['stopSendNotificationWhenHitThreshold'],
        pulumi.decodeBool,
      ),
      warningThreshold: pulumi.decodeOptionalInput(
        map['warningThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
