// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_access_scope_match_path_destination.dart';
import 'network_insights_access_scope_match_path_source.dart';

class const NetworkInsightsAccessScopeMatchPath({
  /// Path statement for the destination.
  /// See `source` and `destination` below for details.
  final pulumi.Input<NetworkInsightsAccessScopeMatchPathDestination?>?
  destination,

  /// Path statement for the source.
  /// See `source` and `destination` below for details.
  final pulumi.Input<NetworkInsightsAccessScopeMatchPathSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeMatchPathDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeMatchPathSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        NetworkInsightsAccessScopeMatchPathDestination.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        NetworkInsightsAccessScopeMatchPathSource.fromMap,
      ),
    );
  }
}
