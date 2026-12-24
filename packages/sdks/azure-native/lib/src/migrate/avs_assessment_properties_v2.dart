// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'avs_assessment_settings.dart';
import 'scope.dart';

/// Assessment properties class.
class const AvsAssessmentPropertiesV2({
  /// Gets or sets the machine assessment ARM ID for VM fallback.
  final pulumi.Input<String?>? fallbackMachineAssessmentArmId,

  /// Gets or sets the scope of assessment.
  final pulumi.Input<Scope?>? scope,

  /// Gets or sets the settings for the assessment.
  final pulumi.Input<AvsAssessmentSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fallbackMachineAssessmentArmId': ?fallbackMachineAssessmentArmId,
      'scope': ?pulumi.Input.mapOptionalInputValue<Scope, Map<String, dynamic>>(
        scope,
        (value) => value.toMap(),
      ),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            AvsAssessmentSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackMachineAssessmentArmId: pulumi.decodeOptionalInput(
        map['fallbackMachineAssessmentArmId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(map['scope'], Scope.fromMap),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        AvsAssessmentSettings.fromMap,
      ),
    );
  }
}
