// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_control_mapping_source_source_keyword.dart';

class const GetControlControlMappingSource({
  required final pulumi.Input<String> sourceDescription,
  required final pulumi.Input<String> sourceFrequency,
  required final pulumi.Input<String> sourceId,
  required final pulumi.Input<List<GetControlControlMappingSourceSourceKeyword>>
  sourceKeywords,
  required final pulumi.Input<String> sourceName,
  required final pulumi.Input<String> sourceSetUpOption,
  required final pulumi.Input<String> sourceType,
  required final pulumi.Input<String> troubleshootingText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceDescription': sourceDescription,
      'sourceFrequency': sourceFrequency,
      'sourceId': sourceId,
      'sourceKeywords':
          pulumi.Input.mapInputValue<
            List<GetControlControlMappingSourceSourceKeyword>,
            List<Map<String, dynamic>>
          >(
            sourceKeywords,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlControlMappingSourceSourceKeyword,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceName': sourceName,
      'sourceSetUpOption': sourceSetUpOption,
      'sourceType': sourceType,
      'troubleshootingText': troubleshootingText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceDescription: pulumi.decodeInput(
        map['sourceDescription'],
        pulumi.decodeString,
      ),
      sourceFrequency: pulumi.decodeInput(
        map['sourceFrequency'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      sourceKeywords: pulumi.decodeInput(
        map['sourceKeywords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlControlMappingSourceSourceKeyword.fromMap,
        ),
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceSetUpOption: pulumi.decodeInput(
        map['sourceSetUpOption'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
      troubleshootingText: pulumi.decodeInput(
        map['troubleshootingText'],
        pulumi.decodeString,
      ),
    );
  }
}
