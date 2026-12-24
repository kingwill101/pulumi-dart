// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dynamic Executor Allocation Properties
class const DynamicExecutorAllocationResponse({
  /// Indicates whether Dynamic Executor Allocation is enabled or not.
  final pulumi.Input<bool?>? enabled,

  /// The maximum number of executors alloted
  final pulumi.Input<int?>? maxExecutors,

  /// The minimum number of executors alloted
  final pulumi.Input<int?>? minExecutors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'maxExecutors': ?maxExecutors,
      'minExecutors': ?minExecutors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxExecutors: pulumi.decodeOptionalInput(
        map['maxExecutors'],
        pulumi.decodeInt,
      ),
      minExecutors: pulumi.decodeOptionalInput(
        map['minExecutors'],
        pulumi.decodeInt,
      ),
    );
  }
}
