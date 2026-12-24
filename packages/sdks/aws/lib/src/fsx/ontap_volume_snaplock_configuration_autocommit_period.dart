// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OntapVolumeSnaplockConfigurationAutocommitPeriod({
  /// Type of time for the autocommit period of a file in an FSx for ONTAP SnapLock volume. Setting this value to `NONE` disables autocommit. Valid values: `MINUTES`, `HOURS`, `DAYS`, `MONTHS`, `YEARS`, `NONE`.
  final pulumi.Input<String?>? type,

  /// Amount of time for the autocommit period of a file in an FSx for ONTAP SnapLock volume.
  final pulumi.Input<int?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeInt),
    );
  }
}
