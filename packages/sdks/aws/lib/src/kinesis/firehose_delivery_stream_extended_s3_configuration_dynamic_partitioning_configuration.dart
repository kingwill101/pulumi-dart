// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamExtendedS3ConfigurationDynamicPartitioningConfiguration({
  /// Enables or disables dynamic partitioning. Defaults to `false`.
  final pulumi.Input<bool?>? enabled,

  /// Total amount of seconds Firehose spends on retries. Valid values between 0 and 7200. Default is 300.
  ///
  /// &gt; **NOTE:** You can enable dynamic partitioning only when you create a new delivery stream. Once you enable dynamic partitioning on a delivery stream, it cannot be disabled on this delivery stream. Therefore, the provider will recreate the resource whenever dynamic partitioning is enabled or disabled.
  final pulumi.Input<int?>? retryDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'retryDuration': ?retryDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      retryDuration: pulumi.decodeOptionalInput(
        map['retryDuration'],
        pulumi.decodeInt,
      ),
    );
  }
}
