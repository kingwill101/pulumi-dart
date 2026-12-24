// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information of estimated or observed impact on various metrics for an Azure SQL Database, Server or Elastic Pool Recommended Action.
class const RecommendedActionImpactRecordResponse({
  /// Gets the absolute value of this dimension if applicable. e.g., Number of Queries affected
  required final pulumi.Input<double> absoluteValue,

  /// Gets the absolute change in the value of this dimension. e.g., Absolute Disk space change in Megabytes
  required final pulumi.Input<double> changeValueAbsolute,

  /// Gets the relative change in the value of this dimension. e.g., Relative Disk space change in Percentage
  required final pulumi.Input<double> changeValueRelative,

  /// Gets the name of the impact dimension. e.g., CPUChange, DiskSpaceChange, NumberOfQueriesAffected.
  required final pulumi.Input<String> dimensionName,

  /// Gets the name of the impact dimension. e.g., CPUChange, DiskSpaceChange, NumberOfQueriesAffected.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'absoluteValue': absoluteValue,
      'changeValueAbsolute': changeValueAbsolute,
      'changeValueRelative': changeValueRelative,
      'dimensionName': dimensionName,
      'unit': unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      absoluteValue: pulumi.decodeInput(
        map['absoluteValue'],
        pulumi.decodeNumber,
      ),
      changeValueAbsolute: pulumi.decodeInput(
        map['changeValueAbsolute'],
        pulumi.decodeNumber,
      ),
      changeValueRelative: pulumi.decodeInput(
        map['changeValueRelative'],
        pulumi.decodeNumber,
      ),
      dimensionName: pulumi.decodeInput(
        map['dimensionName'],
        pulumi.decodeString,
      ),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
