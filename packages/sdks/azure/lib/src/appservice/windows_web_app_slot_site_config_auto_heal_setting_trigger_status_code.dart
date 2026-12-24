// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode({
  /// The number of occurrences of the defined `statusCode` in the specified `interval` on which to trigger this rule.
  required final pulumi.Input<int> count,

  /// The time interval in the form `hh:mm:ss`.
  required final pulumi.Input<String> interval,

  /// The path to which this rule status code applies.
  final pulumi.Input<String?>? path,

  /// The status code for this rule, accepts single status codes and status code ranges. e.g. `500` or `400-499`. Possible values are integers between `101` and `599`
  required final pulumi.Input<String> statusCodeRange,

  /// The Request Sub Status of the Status Code.
  final pulumi.Input<int?>? subStatus,

  /// The Win32 Status Code of the Request.
  final pulumi.Input<int?>? win32StatusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'interval': interval,
      'path': ?path,
      'statusCodeRange': statusCodeRange,
      'subStatus': ?subStatus,
      'win32StatusCode': ?win32StatusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      statusCodeRange: pulumi.decodeInput(
        map['statusCodeRange'],
        pulumi.decodeString,
      ),
      subStatus: pulumi.decodeOptionalInput(map['subStatus'], pulumi.decodeInt),
      win32StatusCode: pulumi.decodeOptionalInput(
        map['win32StatusCode'],
        pulumi.decodeInt,
      ),
    );
  }
}
