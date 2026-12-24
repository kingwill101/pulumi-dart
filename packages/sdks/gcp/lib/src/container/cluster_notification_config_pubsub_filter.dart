// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNotificationConfigPubsubFilter({
  /// Can be used to filter what notifications are sent. Accepted values are `UPGRADE_AVAILABLE_EVENT`, `UPGRADE_EVENT`, `SECURITY_BULLETIN_EVENT` and `UPGRADE_INFO_EVENT`. See [Filtering notifications](https://cloud.google.com/kubernetes-engine/docs/concepts/cluster-notifications#filtering) for more details.
  required final pulumi.Input<List<String>> eventTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eventTypes': eventTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventTypes: pulumi.decodeInput(
        map['eventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
