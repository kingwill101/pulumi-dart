// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_response.dart';

/// Includes various configuration options for a workflow invocation. If both `included_targets` and `included_tags` are unset, all actions will be included.
class const InvocationConfigResponse({
  /// Optional. When set to true, any incremental tables will be fully refreshed.
  required final pulumi.Input<bool> fullyRefreshIncrementalTablesEnabled,

  /// Optional. The set of tags to include.
  required final pulumi.Input<List<String>> includedTags,

  /// Optional. The set of action identifiers to include.
  required final pulumi.Input<List<TargetResponse>> includedTargets,

  /// Optional. The service account to run workflow invocations under.
  required final pulumi.Input<String> serviceAccount,

  /// Optional. When set to true, transitive dependencies of included actions will be executed.
  required final pulumi.Input<bool> transitiveDependenciesIncluded,

  /// Optional. When set to true, transitive dependents of included actions will be executed.
  required final pulumi.Input<bool> transitiveDependentsIncluded,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullyRefreshIncrementalTablesEnabled':
          fullyRefreshIncrementalTablesEnabled,
      'includedTags': includedTags,
      'includedTargets':
          pulumi.Input.mapInputValue<
            List<TargetResponse>,
            List<Map<String, dynamic>>
          >(
            includedTargets,
            (value) =>
                pulumi.Input.encodeList<TargetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'serviceAccount': serviceAccount,
      'transitiveDependenciesIncluded': transitiveDependenciesIncluded,
      'transitiveDependentsIncluded': transitiveDependentsIncluded,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullyRefreshIncrementalTablesEnabled: pulumi.decodeInput(
        map['fullyRefreshIncrementalTablesEnabled'],
        pulumi.decodeBool,
      ),
      includedTags: pulumi.decodeInput(
        map['includedTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedTargets: pulumi.decodeInput(
        map['includedTargets'],
        (value) => pulumi.decodeObjectList(value, TargetResponse.fromMap),
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      transitiveDependenciesIncluded: pulumi.decodeInput(
        map['transitiveDependenciesIncluded'],
        pulumi.decodeBool,
      ),
      transitiveDependentsIncluded: pulumi.decodeInput(
        map['transitiveDependentsIncluded'],
        pulumi.decodeBool,
      ),
    );
  }
}
