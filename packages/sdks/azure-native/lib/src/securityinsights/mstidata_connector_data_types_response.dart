// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mstidata_connector_data_types_response_microsoft_emerging_threat_feed.dart';

/// The available data types for Microsoft Threat Intelligence data connector.
class const MSTIDataConnectorDataTypesResponse({
  /// Data type for Microsoft Threat Intelligence data connector.
  required final pulumi.Input<
    MSTIDataConnectorDataTypesResponseMicrosoftEmergingThreatFeed
  >
  microsoftEmergingThreatFeed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'microsoftEmergingThreatFeed':
          pulumi.Input.mapInputValue<
            MSTIDataConnectorDataTypesResponseMicrosoftEmergingThreatFeed,
            Map<String, dynamic>
          >(microsoftEmergingThreatFeed, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      microsoftEmergingThreatFeed: pulumi.decodeObjectInput(
        map['microsoftEmergingThreatFeed'],
        MSTIDataConnectorDataTypesResponseMicrosoftEmergingThreatFeed.fromMap,
      ),
    );
  }
}
