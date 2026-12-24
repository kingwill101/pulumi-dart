// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VaultNotification({
  /// You can configure a vault to publish a notification for `ArchiveRetrievalCompleted` and `InventoryRetrievalCompleted` events.
  required final pulumi.Input<List<String>> events,

  /// SNS Topic ARN.
  required final pulumi.Input<String> snsTopic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'events': events, 'snsTopic': snsTopic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snsTopic: pulumi.decodeInput(map['snsTopic'], pulumi.decodeString),
    );
  }
}
