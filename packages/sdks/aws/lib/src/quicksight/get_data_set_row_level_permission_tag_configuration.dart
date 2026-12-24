// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_row_level_permission_tag_configuration_tag_rule.dart';

class const GetDataSetRowLevelPermissionTagConfiguration({
  required final pulumi.Input<String> status,
  required final pulumi.Input<
    List<GetDataSetRowLevelPermissionTagConfigurationTagRule>
  >
  tagRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'tagRules':
          pulumi.Input.mapInputValue<
            List<GetDataSetRowLevelPermissionTagConfigurationTagRule>,
            List<Map<String, dynamic>>
          >(
            tagRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetRowLevelPermissionTagConfigurationTagRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tagRules: pulumi.decodeInput(
        map['tagRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetRowLevelPermissionTagConfigurationTagRule.fromMap,
        ),
      ),
    );
  }
}
