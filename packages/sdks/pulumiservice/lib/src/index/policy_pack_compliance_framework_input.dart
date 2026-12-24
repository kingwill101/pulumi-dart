// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyPackComplianceFrameworkInput({
  /// Compliance framework name (e.g. "PCI-DSS", "SOC2").
  required final pulumi.Input<String> name,

  /// Reference to the framework (e.g. a control ID).
  final pulumi.Input<String?>? reference,

  /// Free-form specification text.
  final pulumi.Input<String?>? specification,

  /// Compliance framework version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'reference': ?reference,
      'specification': ?specification,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      reference: pulumi.decodeOptionalInput(
        map['reference'],
        pulumi.decodeString,
      ),
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
