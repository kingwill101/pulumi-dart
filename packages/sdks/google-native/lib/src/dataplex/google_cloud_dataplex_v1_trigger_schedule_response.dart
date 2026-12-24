// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The scan is scheduled to run periodically.
class const GoogleCloudDataplexV1TriggerScheduleResponse({
  /// Cron (https://en.wikipedia.org/wiki/Cron) schedule for running scans periodically.To explicitly set a timezone in the cron tab, apply a prefix in the cron tab: "CRON_TZ=${IANA_TIME_ZONE}" or "TZ=${IANA_TIME_ZONE}". The ${IANA_TIME_ZONE} may only be a valid string from IANA time zone database (wikipedia (https://en.wikipedia.org/wiki/List_of_tz_database_time_zones#List)). For example, CRON_TZ=America/New_York 1 * * * *, or TZ=America/New_York 1 * * * *.This field is required for Schedule scans.
  required final pulumi.Input<String> cron,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cron': cron};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(cron: pulumi.decodeInput(map['cron'], pulumi.decodeString));
  }
}
