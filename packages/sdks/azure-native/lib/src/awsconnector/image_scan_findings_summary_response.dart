// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ImageScanFindingsSummary
class const ImageScanFindingsSummaryResponse({
  /// &lt;p&gt;The image vulnerability counts, sorted by severity.&lt;/p&gt;
  final pulumi.Input<Map<String, int>?>? findingSeverityCounts,

  /// &lt;p&gt;The time of the last completed image scan.&lt;/p&gt;
  final pulumi.Input<String?>? imageScanCompletedAt,

  /// &lt;p&gt;The time when the vulnerability data was last scanned.&lt;/p&gt;
  final pulumi.Input<String?>? vulnerabilitySourceUpdatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'findingSeverityCounts': ?findingSeverityCounts,
      'imageScanCompletedAt': ?imageScanCompletedAt,
      'vulnerabilitySourceUpdatedAt': ?vulnerabilitySourceUpdatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      findingSeverityCounts: pulumi.decodeOptionalInput(
        map['findingSeverityCounts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      imageScanCompletedAt: pulumi.decodeOptionalInput(
        map['imageScanCompletedAt'],
        pulumi.decodeString,
      ),
      vulnerabilitySourceUpdatedAt: pulumi.decodeOptionalInput(
        map['vulnerabilitySourceUpdatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
