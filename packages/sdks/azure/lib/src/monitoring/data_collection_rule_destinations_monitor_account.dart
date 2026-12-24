// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCollectionRuleDestinationsMonitorAccount({
  /// The resource ID of the Monitor Account.
  required final pulumi.Input<String> monitorAccountId,

  /// The name which should be used for this destination. This name should be unique across all destinations regardless of type within the Data Collection Rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitorAccountId': monitorAccountId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitorAccountId: pulumi.decodeInput(
        map['monitorAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
