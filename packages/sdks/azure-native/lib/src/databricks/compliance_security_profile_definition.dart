// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of Compliance Security Profile feature.
class const ComplianceSecurityProfileDefinition({
  /// Compliance standards associated with the workspace.
  final pulumi.Input<List<dynamic>?>? complianceStandards,
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceStandards': ?complianceStandards,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceStandards: pulumi.decodeOptionalInput(
        map['complianceStandards'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
