// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data type for Microsoft Threat Intelligence data connector.
class const MSTIDataConnectorDataTypesResponseMicrosoftEmergingThreatFeed({
  /// The lookback period for the feed to be imported. The date-time to begin importing the feed from, for example: 2024-01-01T00:00:00.000Z.
  required final pulumi.Input<String> lookbackPeriod,

  /// Describe whether this data type connection is enabled or not.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lookbackPeriod': lookbackPeriod, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lookbackPeriod: pulumi.decodeInput(
        map['lookbackPeriod'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
