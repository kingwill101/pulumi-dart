// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineSqlInstance({
  /// Specifies if the SQL Server is optimized for adhoc workloads. Possible values are `true` and `false`. Defaults to `false`.
  final pulumi.Input<bool?>? adhocWorkloadsOptimizationEnabled,

  /// Collation of the SQL Server. Defaults to `SQL_Latin1_General_CP1_CI_AS`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? collation,

  /// Specifies if Instant File Initialization is enabled for the SQL Server. Possible values are `true` and `false`. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? instantFileInitializationEnabled,

  /// Specifies if Lock Pages in Memory is enabled for the SQL Server. Possible values are `true` and `false`. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? lockPagesInMemoryEnabled,

  /// Maximum Degree of Parallelism of the SQL Server. Possible values are between `0` and `32767`. Defaults to `0`.
  final pulumi.Input<int?>? maxDop,

  /// Maximum amount memory that SQL Server Memory Manager can allocate to the SQL Server process. Possible values are between `128` and `2147483647` Defaults to `2147483647`.
  final pulumi.Input<int?>? maxServerMemoryMb,

  /// Minimum amount memory that SQL Server Memory Manager can allocate to the SQL Server process. Possible values are between `0` and `2147483647` Defaults to `0`.
  ///
  /// &gt; **Note:** `maxServerMemoryMb` must be greater than or equal to `minServerMemoryMb`
  final pulumi.Input<int?>? minServerMemoryMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adhocWorkloadsOptimizationEnabled': ?adhocWorkloadsOptimizationEnabled,
      'collation': ?collation,
      'instantFileInitializationEnabled': ?instantFileInitializationEnabled,
      'lockPagesInMemoryEnabled': ?lockPagesInMemoryEnabled,
      'maxDop': ?maxDop,
      'maxServerMemoryMb': ?maxServerMemoryMb,
      'minServerMemoryMb': ?minServerMemoryMb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adhocWorkloadsOptimizationEnabled: pulumi.decodeOptionalInput(
        map['adhocWorkloadsOptimizationEnabled'],
        pulumi.decodeBool,
      ),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      instantFileInitializationEnabled: pulumi.decodeOptionalInput(
        map['instantFileInitializationEnabled'],
        pulumi.decodeBool,
      ),
      lockPagesInMemoryEnabled: pulumi.decodeOptionalInput(
        map['lockPagesInMemoryEnabled'],
        pulumi.decodeBool,
      ),
      maxDop: pulumi.decodeOptionalInput(map['maxDop'], pulumi.decodeInt),
      maxServerMemoryMb: pulumi.decodeOptionalInput(
        map['maxServerMemoryMb'],
        pulumi.decodeInt,
      ),
      minServerMemoryMb: pulumi.decodeOptionalInput(
        map['minServerMemoryMb'],
        pulumi.decodeInt,
      ),
    );
  }
}
