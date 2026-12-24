// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ArchiveRetentionActual({
  /// Retention period for the archive. Possible values: `THREE_MONTHS`, `SIX_MONTHS`, `NINE_MONTHS`, `ONE_YEAR`, `EIGHTEEN_MONTHS`, `TWO_YEARS`, `THIRTY_MONTHS`, `THREE_YEARS`, `FOUR_YEARS`, `FIVE_YEARS`, `SIX_YEARS`, `SEVEN_YEARS`, `EIGHT_YEARS`, `NINE_YEARS`, `TEN_YEARS`, `PERMANENT`.
  required final pulumi.Input<String> retentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retentionPeriod': retentionPeriod};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPeriod: pulumi.decodeInput(
        map['retentionPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
