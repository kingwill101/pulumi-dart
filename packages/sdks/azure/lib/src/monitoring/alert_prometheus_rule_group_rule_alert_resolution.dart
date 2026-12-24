// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPrometheusRuleGroupRuleAlertResolution({
  /// Is the alert auto-resolution? Possible values are `true` and `false`.
  final pulumi.Input<bool?>? autoResolved,

  /// Specifies the alert auto-resolution interval, represented in ISO 8601 duration format.
  final pulumi.Input<String?>? timeToResolve,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoResolved': ?autoResolved,
      'timeToResolve': ?timeToResolve,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoResolved: pulumi.decodeOptionalInput(
        map['autoResolved'],
        pulumi.decodeBool,
      ),
      timeToResolve: pulumi.decodeOptionalInput(
        map['timeToResolve'],
        pulumi.decodeString,
      ),
    );
  }
}
