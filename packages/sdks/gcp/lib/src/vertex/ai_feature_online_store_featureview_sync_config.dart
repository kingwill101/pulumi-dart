// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiFeatureOnlineStoreFeatureviewSyncConfig({
  /// If true, syncs the FeatureView in a continuous manner to Online Store.
  final pulumi.Input<bool?>? continuous,

  /// Cron schedule (https://en.wikipedia.org/wiki/Cron) to launch scheduled runs.
  /// To explicitly set a timezone to the cron tab, apply a prefix in the cron tab: "CRON_TZ=${IANA_TIME_ZONE}" or "TZ=${IANA_TIME_ZONE}".
  final pulumi.Input<String?>? cron,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'continuous': ?continuous, 'cron': ?cron};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continuous: pulumi.decodeOptionalInput(
        map['continuous'],
        pulumi.decodeBool,
      ),
      cron: pulumi.decodeOptionalInput(map['cron'], pulumi.decodeString),
    );
  }
}
