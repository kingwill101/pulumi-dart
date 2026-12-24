// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_collection_rule_data_source_log_file_setting_text.dart';

class const GetDataCollectionRuleDataSourceLogFileSetting({
  /// A `text` block as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDataSourceLogFileSettingText>
  >
  texts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'texts':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourceLogFileSettingText>,
            List<Map<String, dynamic>>
          >(
            texts,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceLogFileSettingText,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      texts: pulumi.decodeInput(
        map['texts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceLogFileSettingText.fromMap,
        ),
      ),
    );
  }
}
