// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_access_scope_exclude_path_source_packet_header_statement.dart';
import 'network_insights_access_scope_exclude_path_source_resource_statement.dart';

class const NetworkInsightsAccessScopeExcludePathSource({
  /// Packet header statement.
  /// See `packetHeaderStatement` below for details.
  final pulumi.Input<
    NetworkInsightsAccessScopeExcludePathSourcePacketHeaderStatement?
  >?
  packetHeaderStatement,

  /// Resource statement.
  /// Exactly one of `resources` or `resourceTypes` must be specified.
  /// See `resourceStatement` below for details.
  final pulumi.Input<
    NetworkInsightsAccessScopeExcludePathSourceResourceStatement?
  >?
  resourceStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'packetHeaderStatement':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeExcludePathSourcePacketHeaderStatement,
            Map<String, dynamic>
          >(packetHeaderStatement, (value) => value.toMap()),
      'resourceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeExcludePathSourceResourceStatement,
            Map<String, dynamic>
          >(resourceStatement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      packetHeaderStatement: pulumi.decodeOptionalObjectInput(
        map['packetHeaderStatement'],
        NetworkInsightsAccessScopeExcludePathSourcePacketHeaderStatement
            .fromMap,
      ),
      resourceStatement: pulumi.decodeOptionalObjectInput(
        map['resourceStatement'],
        NetworkInsightsAccessScopeExcludePathSourceResourceStatement.fromMap,
      ),
    );
  }
}
