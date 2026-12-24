// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCollectionRuleDestinationsEventHubDirect({
  /// The resource ID of the Event Hub.
  required final pulumi.Input<String> eventHubId,

  /// The name which should be used for this destination. This name should be unique across all destinations regardless of type within the Data Collection Rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eventHubId': eventHubId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubId: pulumi.decodeInput(map['eventHubId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
