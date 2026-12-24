// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsLogExportDestinationStatusRegion({
  /// Overall delivery status across regions.
  final pulumi.Input<String?>? deliveryStatus,
  final pulumi.Input<String?>? errorCode,
  final pulumi.Input<int?>? errorHttpStatus,
  final pulumi.Input<String?>? errorMessage,

  /// Per-region status entries with `region`, `deliveryStatus`,
  /// and optional error fields (`errorCode`, `errorHttpStatus`, `errorMessage`).
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryStatus': ?deliveryStatus,
      'errorCode': ?errorCode,
      'errorHttpStatus': ?errorHttpStatus,
      'errorMessage': ?errorMessage,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryStatus: pulumi.decodeOptionalInput(
        map['deliveryStatus'],
        pulumi.decodeString,
      ),
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorHttpStatus: pulumi.decodeOptionalInput(
        map['errorHttpStatus'],
        pulumi.decodeInt,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
