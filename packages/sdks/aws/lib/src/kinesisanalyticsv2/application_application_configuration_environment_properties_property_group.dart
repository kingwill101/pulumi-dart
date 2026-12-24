// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationEnvironmentPropertiesPropertyGroup({
  /// Key of the application execution property key-value map.
  required final pulumi.Input<String> propertyGroupId,

  /// Application execution property key-value map.
  required final pulumi.Input<Map<String, String>> propertyMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propertyGroupId': propertyGroupId,
      'propertyMap': propertyMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propertyGroupId: pulumi.decodeInput(
        map['propertyGroupId'],
        pulumi.decodeString,
      ),
      propertyMap: pulumi.decodeInput(
        map['propertyMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
