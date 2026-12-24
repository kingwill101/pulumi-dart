// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AutoManagement resources.
class const AutoManagementState({
  /// Map of AWS services excluded from Automatic Management. You will need to include the AWS service code and one or more Service Quotas codes.
  final pulumi.Input<Map<String, List<String>>?>? exclusionList,

  /// The AWS User Notifications ARN for Automatic Management notifications.
  final pulumi.Input<String?>? notificationArn,

  /// The opt-in level for Automatic Management. Valid values: `ACCOUNT`.
  final pulumi.Input<String?>? optInLevel,

  /// The opt-in type for Automatic Management. Valid values: `NotifyOnly`, `NotifyAndAdjust`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? optInType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionList': ?exclusionList,
      'notificationArn': ?notificationArn,
      'optInLevel': ?optInLevel,
      'optInType': ?optInType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionList: pulumi.decodeOptionalInput(
        map['exclusionList'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      notificationArn: pulumi.decodeOptionalInput(
        map['notificationArn'],
        pulumi.decodeString,
      ),
      optInLevel: pulumi.decodeOptionalInput(
        map['optInLevel'],
        pulumi.decodeString,
      ),
      optInType: pulumi.decodeOptionalInput(
        map['optInType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
