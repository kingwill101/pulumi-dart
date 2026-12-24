// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Usage metrics represent approximate total resources consumed by a workload.
class const UsageMetricsResponse({
  /// Optional. Accelerator type being used, if any
  required final pulumi.Input<String> acceleratorType,

  /// Optional. Accelerator usage in (milliAccelerator x seconds) (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing)).
  required final pulumi.Input<String> milliAcceleratorSeconds,

  /// Optional. DCU (Dataproc Compute Units) usage in (milliDCU x seconds) (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing)).
  required final pulumi.Input<String> milliDcuSeconds,

  /// Optional. Shuffle storage usage in (GB x seconds) (see Dataproc Serverless pricing (https://cloud.google.com/dataproc-serverless/pricing)).
  required final pulumi.Input<String> shuffleStorageGbSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': acceleratorType,
      'milliAcceleratorSeconds': milliAcceleratorSeconds,
      'milliDcuSeconds': milliDcuSeconds,
      'shuffleStorageGbSeconds': shuffleStorageGbSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      milliAcceleratorSeconds: pulumi.decodeInput(
        map['milliAcceleratorSeconds'],
        pulumi.decodeString,
      ),
      milliDcuSeconds: pulumi.decodeInput(
        map['milliDcuSeconds'],
        pulumi.decodeString,
      ),
      shuffleStorageGbSeconds: pulumi.decodeInput(
        map['shuffleStorageGbSeconds'],
        pulumi.decodeString,
      ),
    );
  }
}
