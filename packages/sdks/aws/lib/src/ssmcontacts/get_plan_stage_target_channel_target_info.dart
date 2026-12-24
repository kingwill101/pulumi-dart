// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPlanStageTargetChannelTargetInfo({
  required final pulumi.Input<String> contactChannelId,
  required final pulumi.Input<int> retryIntervalInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactChannelId': contactChannelId,
      'retryIntervalInMinutes': retryIntervalInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactChannelId: pulumi.decodeInput(
        map['contactChannelId'],
        pulumi.decodeString,
      ),
      retryIntervalInMinutes: pulumi.decodeInput(
        map['retryIntervalInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
