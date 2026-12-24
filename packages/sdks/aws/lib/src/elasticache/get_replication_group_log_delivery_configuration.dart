// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReplicationGroupLogDeliveryConfiguration({
  required final pulumi.Input<String> destination,
  required final pulumi.Input<String> destinationType,
  required final pulumi.Input<String> logFormat,
  required final pulumi.Input<String> logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'destinationType': destinationType,
      'logFormat': logFormat,
      'logType': logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      destinationType: pulumi.decodeInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
      logFormat: pulumi.decodeInput(map['logFormat'], pulumi.decodeString),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
    );
  }
}
