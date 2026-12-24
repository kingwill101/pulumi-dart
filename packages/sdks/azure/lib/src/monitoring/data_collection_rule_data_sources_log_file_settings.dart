// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_data_sources_log_file_settings_text.dart';

class const DataCollectionRuleDataSourcesLogFileSettings({
  /// A `text` block as defined below.
  required final pulumi.Input<DataCollectionRuleDataSourcesLogFileSettingsText>
  text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text':
          pulumi.Input.mapInputValue<
            DataCollectionRuleDataSourcesLogFileSettingsText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeObjectInput(
        map['text'],
        DataCollectionRuleDataSourcesLogFileSettingsText.fromMap,
      ),
    );
  }
}
