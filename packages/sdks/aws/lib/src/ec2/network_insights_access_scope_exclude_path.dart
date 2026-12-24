// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_access_scope_exclude_path_destination.dart';
import 'network_insights_access_scope_exclude_path_source.dart';
import 'network_insights_access_scope_exclude_path_through_resource.dart';

class const NetworkInsightsAccessScopeExcludePath({
  /// Path statement for the destination.
  /// See `source` and `destination` below for details.
  final pulumi.Input<NetworkInsightsAccessScopeExcludePathDestination?>?
  destination,

  /// Path statement for the source.
  /// See `source` and `destination` below for details.
  final pulumi.Input<NetworkInsightsAccessScopeExcludePathSource?>? source,

  /// Path statement for through resources.
  /// See `throughResources` below for details.
  final pulumi.Input<
    List<NetworkInsightsAccessScopeExcludePathThroughResource>?
  >?
  throughResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeExcludePathDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeExcludePathSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'throughResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAccessScopeExcludePathThroughResource>,
            List<Map<String, dynamic>>
          >(
            throughResources,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAccessScopeExcludePathThroughResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        NetworkInsightsAccessScopeExcludePathDestination.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        NetworkInsightsAccessScopeExcludePathSource.fromMap,
      ),
      throughResources: pulumi.decodeOptionalInput(
        map['throughResources'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAccessScopeExcludePathThroughResource.fromMap,
        ),
      ),
    );
  }
}
