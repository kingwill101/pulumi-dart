// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specific issue for a particular config diagnostics validator
class const ConfigDiagnosticsValidatorResultIssueResponse({
  /// List of domain resource property name or values used to compose a rich description.
  final pulumi.Input<List<String>?>? descriptionParams,

  /// Validation issue identifier.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'descriptionParams': ?descriptionParams,
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      descriptionParams: pulumi.decodeOptionalInput(
        map['descriptionParams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
