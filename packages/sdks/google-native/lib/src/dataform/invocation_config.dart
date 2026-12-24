// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target.dart';

/// Includes various configuration options for a workflow invocation. If both `included_targets` and `included_tags` are unset, all actions will be included.
class const InvocationConfig({
  /// Optional. When set to true, any incremental tables will be fully refreshed.
  final pulumi.Input<bool?>? fullyRefreshIncrementalTablesEnabled,

  /// Optional. The set of tags to include.
  final pulumi.Input<List<String>?>? includedTags,

  /// Optional. The set of action identifiers to include.
  final pulumi.Input<List<Target>?>? includedTargets,

  /// Optional. The service account to run workflow invocations under.
  final pulumi.Input<String?>? serviceAccount,

  /// Optional. When set to true, transitive dependencies of included actions will be executed.
  final pulumi.Input<bool?>? transitiveDependenciesIncluded,

  /// Optional. When set to true, transitive dependents of included actions will be executed.
  final pulumi.Input<bool?>? transitiveDependentsIncluded,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullyRefreshIncrementalTablesEnabled':
          ?fullyRefreshIncrementalTablesEnabled,
      'includedTags': ?includedTags,
      'includedTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<Target>,
            List<Map<String, dynamic>>
          >(
            includedTargets,
            (value) => pulumi.Input.encodeList<Target, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'serviceAccount': ?serviceAccount,
      'transitiveDependenciesIncluded': ?transitiveDependenciesIncluded,
      'transitiveDependentsIncluded': ?transitiveDependentsIncluded,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullyRefreshIncrementalTablesEnabled: pulumi.decodeOptionalInput(
        map['fullyRefreshIncrementalTablesEnabled'],
        pulumi.decodeBool,
      ),
      includedTags: pulumi.decodeOptionalInput(
        map['includedTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedTargets: pulumi.decodeOptionalInput(
        map['includedTargets'],
        (value) => pulumi.decodeObjectList(value, Target.fromMap),
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      transitiveDependenciesIncluded: pulumi.decodeOptionalInput(
        map['transitiveDependenciesIncluded'],
        pulumi.decodeBool,
      ),
      transitiveDependentsIncluded: pulumi.decodeOptionalInput(
        map['transitiveDependentsIncluded'],
        pulumi.decodeBool,
      ),
    );
  }
}
