// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class InsightsLogExportDestinationStatusRegion {
  /// Overall delivery status across regions.
  final pulumi.Input<String?>? deliveryStatus;
  final pulumi.Input<String?>? errorCode;
  final pulumi.Input<int?>? errorHttpStatus;
  final pulumi.Input<String?>? errorMessage;
  /// Per-region status entries with `region`, `deliveryStatus`,
  /// and optional error fields (`errorCode`, `errorHttpStatus`, `errorMessage`).
  final pulumi.Input<String?>? region;

  /// Creates a new [InsightsLogExportDestinationStatusRegion].
  /// [deliveryStatus] Overall delivery status across regions.
  /// [errorCode] Optional.
  /// [errorHttpStatus] Optional.
  /// [errorMessage] Optional.
  /// [region] Per-region status entries with `region`, `deliveryStatus`,
  const InsightsLogExportDestinationStatusRegion({
    this.deliveryStatus,
    this.errorCode,
    this.errorHttpStatus,
    this.errorMessage,
    this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryStatus': ?deliveryStatus,
      'errorCode': ?errorCode,
      'errorHttpStatus': ?errorHttpStatus,
      'errorMessage': ?errorMessage,
      'region': ?region,
    };
  }

  factory InsightsLogExportDestinationStatusRegion.fromMap(Map<String, dynamic> map) {
    return InsightsLogExportDestinationStatusRegion(
      deliveryStatus: (() { final guardedValue = map['deliveryStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      errorCode: (() { final guardedValue = map['errorCode']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      errorHttpStatus: (() { final guardedValue = map['errorHttpStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      errorMessage: (() { final guardedValue = map['errorMessage']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
