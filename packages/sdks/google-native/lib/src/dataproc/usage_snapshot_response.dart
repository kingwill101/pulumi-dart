// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The usage snapshot represents the resources consumed by a workload at a specified time.
class const UsageSnapshotResponse({
  /// Optional. Accelerator type being used, if any
  required final pulumi.Input<String> acceleratorType,

  /// Optional. Milli (one-thousandth) accelerator. (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing))
  required final pulumi.Input<String> milliAccelerator,

  /// Optional. Milli (one-thousandth) Dataproc Compute Units (DCUs) (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing)).
  required final pulumi.Input<String> milliDcu,

  /// Optional. Milli (one-thousandth) Dataproc Compute Units (DCUs) charged at premium tier (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing)).
  required final pulumi.Input<String> milliDcuPremium,

  /// Optional. Shuffle Storage in gigabytes (GB). (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing))
  required final pulumi.Input<String> shuffleStorageGb,

  /// Optional. Shuffle Storage in gigabytes (GB) charged at premium tier. (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing))
  required final pulumi.Input<String> shuffleStorageGbPremium,

  /// Optional. The timestamp of the usage snapshot.
  required final pulumi.Input<String> snapshotTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': acceleratorType,
      'milliAccelerator': milliAccelerator,
      'milliDcu': milliDcu,
      'milliDcuPremium': milliDcuPremium,
      'shuffleStorageGb': shuffleStorageGb,
      'shuffleStorageGbPremium': shuffleStorageGbPremium,
      'snapshotTime': snapshotTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      milliAccelerator: pulumi.decodeInput(
        map['milliAccelerator'],
        pulumi.decodeString,
      ),
      milliDcu: pulumi.decodeInput(map['milliDcu'], pulumi.decodeString),
      milliDcuPremium: pulumi.decodeInput(
        map['milliDcuPremium'],
        pulumi.decodeString,
      ),
      shuffleStorageGb: pulumi.decodeInput(
        map['shuffleStorageGb'],
        pulumi.decodeString,
      ),
      shuffleStorageGbPremium: pulumi.decodeInput(
        map['shuffleStorageGbPremium'],
        pulumi.decodeString,
      ),
      snapshotTime: pulumi.decodeInput(
        map['snapshotTime'],
        pulumi.decodeString,
      ),
    );
  }
}
