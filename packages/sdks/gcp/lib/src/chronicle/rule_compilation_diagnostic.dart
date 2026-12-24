// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_compilation_diagnostic_position.dart';

class const RuleCompilationDiagnostic({
  /// (Output)
  /// Output only. The diagnostic message.
  final pulumi.Input<String?>? message,

  /// CompilationPosition represents the location of a compilation diagnostic in
  /// rule text.
  /// Structure is documented below.
  final pulumi.Input<RuleCompilationDiagnosticPosition?>? position,

  /// (Output)
  /// Output only. The severity of a rule's compilation diagnostic.
  /// Possible values:
  /// SEVERITY_UNSPECIFIED
  /// WARNING
  /// ERROR
  final pulumi.Input<String?>? severity,

  /// (Output)
  /// Output only. Link to documentation that describes a diagnostic in more detail.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': ?message,
      'position':
          ?pulumi.Input.mapOptionalInputValue<
            RuleCompilationDiagnosticPosition,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'severity': ?severity,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      position: pulumi.decodeOptionalObjectInput(
        map['position'],
        RuleCompilationDiagnosticPosition.fromMap,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
