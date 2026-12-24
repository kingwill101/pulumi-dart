// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ActualCapacityInfoResponse {
  /// Gets or sets the number of instances (scale units) which have Failed provisioning state and have target group payload.
  final pulumi.Input<int?>? failed;

  /// Gets or sets the number of instances (scale units) which have Failed provisioning state but do not have target group payload.
  final pulumi.Input<int?>? outdatedFailed;

  /// Gets or sets the number of instances (scale units) which have Succeeded provisioning state but do not have target group payload.
  final pulumi.Input<int?>? outdatedSucceeded;

  /// Gets or sets the number of instances (scale units) which have Succeeded provisioning state and target group payload.
  final pulumi.Input<int?>? succeeded;

  /// Gets or sets the total number of instances (scale units) regardless of provisioning state or whether current group payload version matches the target group payload.
  final pulumi.Input<int?>? total;

  /// Creates a new [ActualCapacityInfoResponse].
  /// [failed] Gets or sets the number of instances (scale units) which have Failed provisioning state and have target group payload.
  /// [outdatedFailed] Gets or sets the number of instances (scale units) which have Failed provisioning state but do not have target group payload.
  /// [outdatedSucceeded] Gets or sets the number of instances (scale units) which have Succeeded provisioning state but do not have target group payload.
  /// [succeeded] Gets or sets the number of instances (scale units) which have Succeeded provisioning state and target group payload.
  /// [total] Gets or sets the total number of instances (scale units) regardless of provisioning state or whether current group payload version matches the target group payload.
  new({
    pulumi.Input<int?>? failed,
    pulumi.Input<int?>? outdatedFailed,
    pulumi.Input<int?>? outdatedSucceeded,
    pulumi.Input<int?>? succeeded,
    pulumi.Input<int?>? total,
  }) : failed = failed ?? pulumi.Input.fromValue(0),
       outdatedFailed = outdatedFailed ?? pulumi.Input.fromValue(0),
       outdatedSucceeded = outdatedSucceeded ?? pulumi.Input.fromValue(0),
       succeeded = succeeded ?? pulumi.Input.fromValue(0),
       total = total ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failed': ?failed,
      'outdatedFailed': ?outdatedFailed,
      'outdatedSucceeded': ?outdatedSucceeded,
      'succeeded': ?succeeded,
      'total': ?total,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failed: pulumi.decodeOptionalInput(map['failed'], pulumi.decodeInt),
      outdatedFailed: pulumi.decodeOptionalInput(
        map['outdatedFailed'],
        pulumi.decodeInt,
      ),
      outdatedSucceeded: pulumi.decodeOptionalInput(
        map['outdatedSucceeded'],
        pulumi.decodeInt,
      ),
      succeeded: pulumi.decodeOptionalInput(map['succeeded'], pulumi.decodeInt),
      total: pulumi.decodeOptionalInput(map['total'], pulumi.decodeInt),
    );
  }
}
