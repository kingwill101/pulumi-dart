// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// List of features that are enabled for the database
class const SqlServerDatabaseResourcePropertiesResponseDatabaseOptions({
  final pulumi.Input<bool?>? isAutoCloseOn,
  final pulumi.Input<bool?>? isAutoCreateStatsOn,
  final pulumi.Input<bool?>? isAutoShrinkOn,
  final pulumi.Input<bool?>? isAutoUpdateStatsOn,
  final pulumi.Input<bool?>? isEncrypted,
  final pulumi.Input<bool?>? isMemoryOptimizationEnabled,
  final pulumi.Input<bool?>? isRemoteDataArchiveEnabled,
  final pulumi.Input<bool?>? isTrustworthyOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isAutoCloseOn': ?isAutoCloseOn,
      'isAutoCreateStatsOn': ?isAutoCreateStatsOn,
      'isAutoShrinkOn': ?isAutoShrinkOn,
      'isAutoUpdateStatsOn': ?isAutoUpdateStatsOn,
      'isEncrypted': ?isEncrypted,
      'isMemoryOptimizationEnabled': ?isMemoryOptimizationEnabled,
      'isRemoteDataArchiveEnabled': ?isRemoteDataArchiveEnabled,
      'isTrustworthyOn': ?isTrustworthyOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isAutoCloseOn: pulumi.decodeOptionalInput(
        map['isAutoCloseOn'],
        pulumi.decodeBool,
      ),
      isAutoCreateStatsOn: pulumi.decodeOptionalInput(
        map['isAutoCreateStatsOn'],
        pulumi.decodeBool,
      ),
      isAutoShrinkOn: pulumi.decodeOptionalInput(
        map['isAutoShrinkOn'],
        pulumi.decodeBool,
      ),
      isAutoUpdateStatsOn: pulumi.decodeOptionalInput(
        map['isAutoUpdateStatsOn'],
        pulumi.decodeBool,
      ),
      isEncrypted: pulumi.decodeOptionalInput(
        map['isEncrypted'],
        pulumi.decodeBool,
      ),
      isMemoryOptimizationEnabled: pulumi.decodeOptionalInput(
        map['isMemoryOptimizationEnabled'],
        pulumi.decodeBool,
      ),
      isRemoteDataArchiveEnabled: pulumi.decodeOptionalInput(
        map['isRemoteDataArchiveEnabled'],
        pulumi.decodeBool,
      ),
      isTrustworthyOn: pulumi.decodeOptionalInput(
        map['isTrustworthyOn'],
        pulumi.decodeBool,
      ),
    );
  }
}
