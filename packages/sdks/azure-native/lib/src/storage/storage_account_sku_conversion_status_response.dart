// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This defines the sku conversion status object for asynchronous sku conversions.
class const StorageAccountSkuConversionStatusResponse({
  /// This property represents the sku conversion end time.
  required final pulumi.Input<String> endTime,

  /// This property indicates the current sku conversion status.
  required final pulumi.Input<String> skuConversionStatus,

  /// This property represents the sku conversion start time.
  required final pulumi.Input<String> startTime,

  /// This property represents the target sku name to which the account sku is being converted asynchronously.
  final pulumi.Input<String?>? targetSkuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'skuConversionStatus': skuConversionStatus,
      'startTime': startTime,
      'targetSkuName': ?targetSkuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      skuConversionStatus: pulumi.decodeInput(
        map['skuConversionStatus'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      targetSkuName: pulumi.decodeOptionalInput(
        map['targetSkuName'],
        pulumi.decodeString,
      ),
    );
  }
}
