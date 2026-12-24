// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to EventHub Resource
class const EventHubProfileResponse({
  /// Resource Id of Adx Instance
  required final pulumi.Input<String> adxInstanceId,

  /// Host Name
  required final pulumi.Input<String> hostName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adxInstanceId': adxInstanceId,
      'hostName': hostName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adxInstanceId: pulumi.decodeInput(
        map['adxInstanceId'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
    );
  }
}
