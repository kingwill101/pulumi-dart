// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_scheduled_alert_details_override_dynamic_property.dart';

class const AlertRuleScheduledAlertDetailsOverride({
  /// The format containing columns name(s) to override the description of this Sentinel Alert Rule.
  final pulumi.Input<String?>? descriptionFormat,

  /// The format containing columns name(s) to override the name of this Sentinel Alert Rule.
  final pulumi.Input<String?>? displayNameFormat,

  /// A list of `dynamicProperty` blocks as defined below.
  final pulumi.Input<
    List<AlertRuleScheduledAlertDetailsOverrideDynamicProperty>?
  >?
  dynamicProperties,

  /// The column name to take the alert severity from.
  final pulumi.Input<String?>? severityColumnName,

  /// The column name to take the alert tactics from.
  final pulumi.Input<String?>? tacticsColumnName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'descriptionFormat': ?descriptionFormat,
      'displayNameFormat': ?displayNameFormat,
      'dynamicProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleScheduledAlertDetailsOverrideDynamicProperty>,
            List<Map<String, dynamic>>
          >(
            dynamicProperties,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleScheduledAlertDetailsOverrideDynamicProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'severityColumnName': ?severityColumnName,
      'tacticsColumnName': ?tacticsColumnName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      descriptionFormat: pulumi.decodeOptionalInput(
        map['descriptionFormat'],
        pulumi.decodeString,
      ),
      displayNameFormat: pulumi.decodeOptionalInput(
        map['displayNameFormat'],
        pulumi.decodeString,
      ),
      dynamicProperties: pulumi.decodeOptionalInput(
        map['dynamicProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleScheduledAlertDetailsOverrideDynamicProperty.fromMap,
        ),
      ),
      severityColumnName: pulumi.decodeOptionalInput(
        map['severityColumnName'],
        pulumi.decodeString,
      ),
      tacticsColumnName: pulumi.decodeOptionalInput(
        map['tacticsColumnName'],
        pulumi.decodeString,
      ),
    );
  }
}
