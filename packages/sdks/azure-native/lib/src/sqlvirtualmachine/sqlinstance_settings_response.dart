// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set the server/instance-level settings for SQL Server.
class const SQLInstanceSettingsResponse({
  /// SQL Server Collation.
  final pulumi.Input<String?>? collation,

  /// SQL Server IFI.
  final pulumi.Input<bool?>? isIfiEnabled,

  /// SQL Server LPIM.
  final pulumi.Input<bool?>? isLpimEnabled,

  /// SQL Server Optimize for Adhoc workloads.
  final pulumi.Input<bool?>? isOptimizeForAdHocWorkloadsEnabled,

  /// SQL Server MAXDOP.
  final pulumi.Input<int?>? maxDop,

  /// SQL Server maximum memory.
  final pulumi.Input<int?>? maxServerMemoryMB,

  /// SQL Server minimum memory.
  final pulumi.Input<int?>? minServerMemoryMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collation': ?collation,
      'isIfiEnabled': ?isIfiEnabled,
      'isLpimEnabled': ?isLpimEnabled,
      'isOptimizeForAdHocWorkloadsEnabled': ?isOptimizeForAdHocWorkloadsEnabled,
      'maxDop': ?maxDop,
      'maxServerMemoryMB': ?maxServerMemoryMB,
      'minServerMemoryMB': ?minServerMemoryMB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      isIfiEnabled: pulumi.decodeOptionalInput(
        map['isIfiEnabled'],
        pulumi.decodeBool,
      ),
      isLpimEnabled: pulumi.decodeOptionalInput(
        map['isLpimEnabled'],
        pulumi.decodeBool,
      ),
      isOptimizeForAdHocWorkloadsEnabled: pulumi.decodeOptionalInput(
        map['isOptimizeForAdHocWorkloadsEnabled'],
        pulumi.decodeBool,
      ),
      maxDop: pulumi.decodeOptionalInput(map['maxDop'], pulumi.decodeInt),
      maxServerMemoryMB: pulumi.decodeOptionalInput(
        map['maxServerMemoryMB'],
        pulumi.decodeInt,
      ),
      minServerMemoryMB: pulumi.decodeOptionalInput(
        map['minServerMemoryMB'],
        pulumi.decodeInt,
      ),
    );
  }
}
