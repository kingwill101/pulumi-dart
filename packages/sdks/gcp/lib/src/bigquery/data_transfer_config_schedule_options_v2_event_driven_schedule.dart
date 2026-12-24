// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataTransferConfigScheduleOptionsV2EventDrivenSchedule({
  /// Pub/Sub subscription name used to receive events. Only the
  /// Google Cloud Storage data source supports this option. Format:
  /// projects/{project}/subscriptions/{subscription}.
  required final pulumi.Input<String> pubsubSubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pubsubSubscription': pubsubSubscription};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsubSubscription: pulumi.decodeInput(
        map['pubsubSubscription'],
        pulumi.decodeString,
      ),
    );
  }
}
