// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_agent_spn_properties_base_response.dart';

/// Collector agent property class.
class const CollectorAgentPropertiesBaseResponse({
  /// Gets the collector agent id.
  final pulumi.Input<String?>? id,

  /// Gets the collector last heartbeat time.
  final pulumi.Input<String?>? lastHeartbeatUtc,

  /// Gets or sets the SPN details.
  final pulumi.Input<CollectorAgentSpnPropertiesBaseResponse?>? spnDetails,

  /// Gets the collector agent version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'lastHeartbeatUtc': ?lastHeartbeatUtc,
      'spnDetails':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorAgentSpnPropertiesBaseResponse,
            Map<String, dynamic>
          >(spnDetails, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      lastHeartbeatUtc: pulumi.decodeOptionalInput(
        map['lastHeartbeatUtc'],
        pulumi.decodeString,
      ),
      spnDetails: pulumi.decodeOptionalObjectInput(
        map['spnDetails'],
        CollectorAgentSpnPropertiesBaseResponse.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
