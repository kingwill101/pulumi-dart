// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_row_level_permission_tag_configuration_tag_rule.dart';

class const DataSetRowLevelPermissionTagConfiguration({
  /// Status of row-level security tags. If enabled, the status is `ENABLED`. If disabled, the status is `DISABLED`.
  final pulumi.Input<String?>? status,

  /// Set of rules associated with row-level security, such as the tag names and columns that they are assigned to. See `tagRules` Block below.
  required final pulumi.Input<
    List<DataSetRowLevelPermissionTagConfigurationTagRule>
  >
  tagRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': ?status,
      'tagRules':
          pulumi.Input.mapInputValue<
            List<DataSetRowLevelPermissionTagConfigurationTagRule>,
            List<Map<String, dynamic>>
          >(
            tagRules,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetRowLevelPermissionTagConfigurationTagRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tagRules: pulumi.decodeInput(
        map['tagRules'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSetRowLevelPermissionTagConfigurationTagRule.fromMap,
        ),
      ),
    );
  }
}
