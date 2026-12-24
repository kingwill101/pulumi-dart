// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelMaintenance({
  /// Day of the week to use for maintenance.
  required final pulumi.Input<String> maintenanceDay,

  /// Hour maintenance will start.
  required final pulumi.Input<String> maintenanceStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceDay': maintenanceDay,
      'maintenanceStartTime': maintenanceStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceDay: pulumi.decodeInput(
        map['maintenanceDay'],
        pulumi.decodeString,
      ),
      maintenanceStartTime: pulumi.decodeInput(
        map['maintenanceStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
