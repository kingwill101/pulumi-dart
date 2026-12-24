// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_property_mapping_response.dart';

/// Settings for how to dynamically override alert static details
class const AlertDetailsOverrideResponse({
  /// the format containing columns name(s) to override the alert description
  final pulumi.Input<String?>? alertDescriptionFormat,

  /// the format containing columns name(s) to override the alert name
  final pulumi.Input<String?>? alertDisplayNameFormat,

  /// List of additional dynamic properties to override
  final pulumi.Input<List<AlertPropertyMappingResponse>?>?
  alertDynamicProperties,

  /// the column name to take the alert severity from
  final pulumi.Input<String?>? alertSeverityColumnName,

  /// the column name to take the alert tactics from
  final pulumi.Input<String?>? alertTacticsColumnName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertDescriptionFormat': ?alertDescriptionFormat,
      'alertDisplayNameFormat': ?alertDisplayNameFormat,
      'alertDynamicProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertPropertyMappingResponse>,
            List<Map<String, dynamic>>
          >(
            alertDynamicProperties,
            (value) =>
                pulumi.Input.encodeList<
                  AlertPropertyMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alertSeverityColumnName': ?alertSeverityColumnName,
      'alertTacticsColumnName': ?alertTacticsColumnName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertDescriptionFormat: pulumi.decodeOptionalInput(
        map['alertDescriptionFormat'],
        pulumi.decodeString,
      ),
      alertDisplayNameFormat: pulumi.decodeOptionalInput(
        map['alertDisplayNameFormat'],
        pulumi.decodeString,
      ),
      alertDynamicProperties: pulumi.decodeOptionalInput(
        map['alertDynamicProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertPropertyMappingResponse.fromMap,
        ),
      ),
      alertSeverityColumnName: pulumi.decodeOptionalInput(
        map['alertSeverityColumnName'],
        pulumi.decodeString,
      ),
      alertTacticsColumnName: pulumi.decodeOptionalInput(
        map['alertTacticsColumnName'],
        pulumi.decodeString,
      ),
    );
  }
}
