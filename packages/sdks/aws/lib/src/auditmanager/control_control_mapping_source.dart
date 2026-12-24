// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_control_mapping_source_source_keyword.dart';

class const ControlControlMappingSource({
  /// Description of the source.
  final pulumi.Input<String?>? sourceDescription,

  /// Frequency of evidence collection. Valid values are `DAILY`, `WEEKLY`, or `MONTHLY`.
  final pulumi.Input<String?>? sourceFrequency,

  /// Unique identifier for the source.
  final pulumi.Input<String?>? sourceId,

  /// Keyword to search for in CloudTrail logs, Config rules, Security Hub checks, and Amazon Web Services API names. See `sourceKeyword` below.
  final pulumi.Input<ControlControlMappingSourceSourceKeyword?>? sourceKeyword,

  /// Name of the source.
  required final pulumi.Input<String> sourceName,

  /// Setup option for the data source. This option reflects if the evidence collection is automated or manual. Valid values are `System_Controls_Mapping` (automated) and `Procedural_Controls_Mapping` (manual).
  required final pulumi.Input<String> sourceSetUpOption,

  /// Type of data source for evidence collection. If `sourceSetUpOption` is manual, the only valid value is `MANUAL`. If `sourceSetUpOption` is automated, valid values are `AWS_Cloudtrail`, `AWS_Config`, `AWS_Security_Hub`, or `AWS_API_Call`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> sourceType,

  /// Instructions for troubleshooting the control.
  final pulumi.Input<String?>? troubleshootingText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceDescription': ?sourceDescription,
      'sourceFrequency': ?sourceFrequency,
      'sourceId': ?sourceId,
      'sourceKeyword':
          ?pulumi.Input.mapOptionalInputValue<
            ControlControlMappingSourceSourceKeyword,
            Map<String, dynamic>
          >(sourceKeyword, (value) => value.toMap()),
      'sourceName': sourceName,
      'sourceSetUpOption': sourceSetUpOption,
      'sourceType': sourceType,
      'troubleshootingText': ?troubleshootingText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceDescription: pulumi.decodeOptionalInput(
        map['sourceDescription'],
        pulumi.decodeString,
      ),
      sourceFrequency: pulumi.decodeOptionalInput(
        map['sourceFrequency'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeOptionalInput(
        map['sourceId'],
        pulumi.decodeString,
      ),
      sourceKeyword: pulumi.decodeOptionalObjectInput(
        map['sourceKeyword'],
        ControlControlMappingSourceSourceKeyword.fromMap,
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceSetUpOption: pulumi.decodeInput(
        map['sourceSetUpOption'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
      troubleshootingText: pulumi.decodeOptionalInput(
        map['troubleshootingText'],
        pulumi.decodeString,
      ),
    );
  }
}
