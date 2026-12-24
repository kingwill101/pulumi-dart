// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_assessment_settings.dart';
import 'scope.dart';

/// Assessment properties class.
class const MachineAssessmentV2Properties({
  /// Gets or sets the scope of assessment.
  final pulumi.Input<Scope?>? scope,

  /// Gets or sets the settings for the assessment.
  final pulumi.Input<MachineAssessmentSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scope': ?pulumi.Input.mapOptionalInputValue<Scope, Map<String, dynamic>>(
        scope,
        (value) => value.toMap(),
      ),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            MachineAssessmentSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeOptionalObjectInput(map['scope'], Scope.fromMap),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        MachineAssessmentSettings.fromMap,
      ),
    );
  }
}
