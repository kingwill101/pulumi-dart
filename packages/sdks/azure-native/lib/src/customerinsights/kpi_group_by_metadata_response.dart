// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The KPI GroupBy field metadata.
class const KpiGroupByMetadataResponse({
  /// The display name.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The name of the field.
  final pulumi.Input<String?>? fieldName,

  /// The type of the field.
  final pulumi.Input<String?>? fieldType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'fieldName': ?fieldName,
      'fieldType': ?fieldType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      fieldName: pulumi.decodeOptionalInput(
        map['fieldName'],
        pulumi.decodeString,
      ),
      fieldType: pulumi.decodeOptionalInput(
        map['fieldType'],
        pulumi.decodeString,
      ),
    );
  }
}
