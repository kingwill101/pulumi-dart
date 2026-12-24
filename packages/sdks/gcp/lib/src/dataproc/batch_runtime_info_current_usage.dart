// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchRuntimeInfoCurrentUsage({
  /// (Output)
  /// Accelerator type being used, if any.
  final pulumi.Input<String?>? acceleratorType,

  /// (Output)
  /// Milli (one-thousandth) accelerator..
  final pulumi.Input<String?>? milliAccelerator,

  /// (Output)
  /// Milli (one-thousandth) Dataproc Compute Units (DCUs).
  final pulumi.Input<String?>? milliDcu,

  /// (Output)
  /// Milli (one-thousandth) Dataproc Compute Units (DCUs) charged at premium tier.
  final pulumi.Input<String?>? milliDcuPremium,

  /// (Output)
  /// Shuffle Storage in gigabytes (GB).
  final pulumi.Input<String?>? shuffleStorageGb,

  /// (Output)
  /// Shuffle Storage in gigabytes (GB) charged at premium tier.
  final pulumi.Input<String?>? shuffleStorageGbPremium,

  /// (Output)
  /// The timestamp of the usage snapshot.
  final pulumi.Input<String?>? snapshotTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': ?acceleratorType,
      'milliAccelerator': ?milliAccelerator,
      'milliDcu': ?milliDcu,
      'milliDcuPremium': ?milliDcuPremium,
      'shuffleStorageGb': ?shuffleStorageGb,
      'shuffleStorageGbPremium': ?shuffleStorageGbPremium,
      'snapshotTime': ?snapshotTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorType: pulumi.decodeOptionalInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      milliAccelerator: pulumi.decodeOptionalInput(
        map['milliAccelerator'],
        pulumi.decodeString,
      ),
      milliDcu: pulumi.decodeOptionalInput(
        map['milliDcu'],
        pulumi.decodeString,
      ),
      milliDcuPremium: pulumi.decodeOptionalInput(
        map['milliDcuPremium'],
        pulumi.decodeString,
      ),
      shuffleStorageGb: pulumi.decodeOptionalInput(
        map['shuffleStorageGb'],
        pulumi.decodeString,
      ),
      shuffleStorageGbPremium: pulumi.decodeOptionalInput(
        map['shuffleStorageGbPremium'],
        pulumi.decodeString,
      ),
      snapshotTime: pulumi.decodeOptionalInput(
        map['snapshotTime'],
        pulumi.decodeString,
      ),
    );
  }
}
