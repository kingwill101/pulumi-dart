// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoscaleSettingProfileRecurrence({
  /// A list of days that this profile takes effect on. Possible values include `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday` and `Sunday`.
  required final pulumi.Input<List<String>> days,

  /// A list containing a single item, which specifies the Hour interval at which this recurrence should be triggered (in 24-hour time). Possible values are from `0` to `23`.
  required final pulumi.Input<int> hours,

  /// A list containing a single item which specifies the Minute interval at which this recurrence should be triggered.
  required final pulumi.Input<int> minutes,

  /// The Time Zone used for the `hours` field. A list of possible values can be found here). Defaults to `UTC`.
  final pulumi.Input<String?>? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': days,
      'hours': hours,
      'minutes': minutes,
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeInput(
        map['days'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hours: pulumi.decodeInput(map['hours'], pulumi.decodeInt),
      minutes: pulumi.decodeInput(map['minutes'], pulumi.decodeInt),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
    );
  }
}
