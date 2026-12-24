// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SdkvoiceSipRuleTargetApplication({
  /// The AWS Region of the target application.
  required final pulumi.Input<String> awsRegion,

  /// Priority of the SIP media application in the target list.
  required final pulumi.Input<int> priority,

  /// The SIP media application ID.
  required final pulumi.Input<String> sipMediaApplicationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRegion': awsRegion,
      'priority': priority,
      'sipMediaApplicationId': sipMediaApplicationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeInput(map['awsRegion'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      sipMediaApplicationId: pulumi.decodeInput(
        map['sipMediaApplicationId'],
        pulumi.decodeString,
      ),
    );
  }
}
