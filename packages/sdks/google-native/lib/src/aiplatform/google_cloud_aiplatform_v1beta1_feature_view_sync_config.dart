// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudAiplatformV1beta1FeatureViewSyncConfig({
  /// Cron schedule (https://en.wikipedia.org/wiki/Cron) to launch scheduled runs. To explicitly set a timezone to the cron tab, apply a prefix in the cron tab: "CRON_TZ=${IANA_TIME_ZONE}" or "TZ=${IANA_TIME_ZONE}". The ${IANA_TIME_ZONE} may only be a valid string from IANA time zone database. For example, "CRON_TZ=America/New_York 1 * * * *", or "TZ=America/New_York 1 * * * *".
  final pulumi.Input<String?>? cron,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cron': ?cron};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cron: pulumi.decodeOptionalInput(map['cron'], pulumi.decodeString),
    );
  }
}
