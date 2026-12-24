// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Part of Management Group diagnostic setting. Specifies the settings for a particular log.
class const ManagementGroupLogSettingsResponse({
  /// Name of a Management Group Diagnostic Log category for a resource type this setting is applied to.
  final pulumi.Input<String?>? category,

  /// Name of a Management Group Diagnostic Log category group for a resource type this setting is applied to.
  final pulumi.Input<String?>? categoryGroup,

  /// a value indicating whether this log is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'categoryGroup': ?categoryGroup,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      categoryGroup: pulumi.decodeOptionalInput(
        map['categoryGroup'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
