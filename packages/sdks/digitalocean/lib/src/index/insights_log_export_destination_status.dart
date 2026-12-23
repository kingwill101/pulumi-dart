// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'insights_log_export_destination_status_region.dart';

class InsightsLogExportDestinationStatus {
  /// Overall delivery status across regions.
  final pulumi.Input<String?>? deliveryStatus;
  /// Per-region status entries with `region`, `deliveryStatus`,
  /// and optional error fields (`errorCode`, `errorHttpStatus`, `errorMessage`).
  final pulumi.Input<List<InsightsLogExportDestinationStatusRegion>?>? regions;

  /// Creates a new [InsightsLogExportDestinationStatus].
  /// [deliveryStatus] Overall delivery status across regions.
  /// [regions] Per-region status entries with `region`, `deliveryStatus`,
  const InsightsLogExportDestinationStatus({
    this.deliveryStatus,
    this.regions,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryStatus': ?deliveryStatus,
      'regions': ?pulumi.Input.mapOptionalInputValue<List<InsightsLogExportDestinationStatusRegion>, List<Map<String, dynamic>>>(regions, (value) => pulumi.Input.encodeList<InsightsLogExportDestinationStatusRegion, Map<String, dynamic>>(value, (value) => value.toMap())),
    };
  }

  factory InsightsLogExportDestinationStatus.fromMap(Map<String, dynamic> map) {
    return InsightsLogExportDestinationStatus(
      deliveryStatus: (() { final guardedValue = map['deliveryStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      regions: (() { final guardedValue = map['regions']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<InsightsLogExportDestinationStatusRegion>(guardedValue, (value) => InsightsLogExportDestinationStatusRegion.fromMap((value as Map).cast<String, dynamic>()))); })(),
    );
  }
}
