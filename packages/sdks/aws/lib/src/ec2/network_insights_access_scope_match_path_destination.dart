// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_access_scope_match_path_destination_packet_header_statement.dart';
import 'network_insights_access_scope_match_path_destination_resource_statement.dart';

class const NetworkInsightsAccessScopeMatchPathDestination({
  /// Packet header statement.
  /// See `packetHeaderStatement` below for details.
  final pulumi.Input<
    NetworkInsightsAccessScopeMatchPathDestinationPacketHeaderStatement?
  >?
  packetHeaderStatement,
  final pulumi.Input<
    NetworkInsightsAccessScopeMatchPathDestinationResourceStatement?
  >?
  resourceStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'packetHeaderStatement':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeMatchPathDestinationPacketHeaderStatement,
            Map<String, dynamic>
          >(packetHeaderStatement, (value) => value.toMap()),
      'resourceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInsightsAccessScopeMatchPathDestinationResourceStatement,
            Map<String, dynamic>
          >(resourceStatement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      packetHeaderStatement: pulumi.decodeOptionalObjectInput(
        map['packetHeaderStatement'],
        NetworkInsightsAccessScopeMatchPathDestinationPacketHeaderStatement
            .fromMap,
      ),
      resourceStatement: pulumi.decodeOptionalObjectInput(
        map['resourceStatement'],
        NetworkInsightsAccessScopeMatchPathDestinationResourceStatement.fromMap,
      ),
    );
  }
}
