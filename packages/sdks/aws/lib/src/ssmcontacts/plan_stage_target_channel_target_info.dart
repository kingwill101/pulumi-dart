// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanStageTargetChannelTargetInfo({
  /// The ARN of the contact channel.
  required final pulumi.Input<String> contactChannelId,

  /// The number of minutes to wait before retrying to send engagement if the engagement initially failed.
  final pulumi.Input<int?>? retryIntervalInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactChannelId': contactChannelId,
      'retryIntervalInMinutes': ?retryIntervalInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactChannelId: pulumi.decodeInput(
        map['contactChannelId'],
        pulumi.decodeString,
      ),
      retryIntervalInMinutes: pulumi.decodeOptionalInput(
        map['retryIntervalInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
