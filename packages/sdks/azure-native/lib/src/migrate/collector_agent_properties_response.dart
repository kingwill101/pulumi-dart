// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_body_agent_spn_properties_response.dart';

class const CollectorAgentPropertiesResponse({
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> lastHeartbeatUtc,
  final pulumi.Input<CollectorBodyAgentSpnPropertiesResponse?>? spnDetails,
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'lastHeartbeatUtc': lastHeartbeatUtc,
      'spnDetails':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorBodyAgentSpnPropertiesResponse,
            Map<String, dynamic>
          >(spnDetails, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastHeartbeatUtc: pulumi.decodeInput(
        map['lastHeartbeatUtc'],
        pulumi.decodeString,
      ),
      spnDetails: pulumi.decodeOptionalObjectInput(
        map['spnDetails'],
        CollectorBodyAgentSpnPropertiesResponse.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
