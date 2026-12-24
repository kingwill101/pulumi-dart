// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryRulesAlertV2Action({
  /// List of Action Group resource IDs to invoke when the alert fires.
  final pulumi.Input<List<String>?>? actionGroups,

  /// Specifies the properties of an alert payload.
  final pulumi.Input<Map<String, String>?>? customProperties,

  /// Custom subject override for all email ids in Azure action group.
  final pulumi.Input<String?>? emailSubject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroups': ?actionGroups,
      'customProperties': ?customProperties,
      'emailSubject': ?emailSubject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroups: pulumi.decodeOptionalInput(
        map['actionGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      emailSubject: pulumi.decodeOptionalInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
    );
  }
}
