// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_access_scope_exclude_path_through_resource_resource_statement.dart';

class const NetworkInsightsAccessScopeExcludePathThroughResource({
  /// Resource statement.
  /// Exactly one of `resources` or `resourceTypes` must be specified.
  /// See `resourceStatement` below for details.
  final pulumi.Input<
    NetworkInsightsAccessScopeExcludePathThroughResourceResourceStatement?
  >?
  resourceStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeExcludePathThroughResourceResourceStatement,
            Map<String, dynamic>
          >(resourceStatement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceStatement: pulumi.decodeOptionalObjectInput(
        map['resourceStatement'],
        NetworkInsightsAccessScopeExcludePathThroughResourceResourceStatement
            .fromMap,
      ),
    );
  }
}
