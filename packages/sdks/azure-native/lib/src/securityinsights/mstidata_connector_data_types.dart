// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mstidata_connector_data_types_microsoft_emerging_threat_feed.dart';

/// The available data types for Microsoft Threat Intelligence data connector.
class const MSTIDataConnectorDataTypes({
  /// Data type for Microsoft Threat Intelligence data connector.
  required final pulumi.Input<
    MSTIDataConnectorDataTypesMicrosoftEmergingThreatFeed
  >
  microsoftEmergingThreatFeed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'microsoftEmergingThreatFeed':
          pulumi.Input.mapInputValue<
            MSTIDataConnectorDataTypesMicrosoftEmergingThreatFeed,
            Map<String, dynamic>
          >(microsoftEmergingThreatFeed, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      microsoftEmergingThreatFeed: pulumi.decodeObjectInput(
        map['microsoftEmergingThreatFeed'],
        MSTIDataConnectorDataTypesMicrosoftEmergingThreatFeed.fromMap,
      ),
    );
  }
}
