// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_details_response.dart';
import 'scope_response.dart';
import 'web_app_assessment_settings_response.dart';

/// WebApp assessment resource properties.
class const WebAppAssessmentV3PropertiesResponse({
  /// Gets or sets the details of the assessment.
  final pulumi.Input<AssessmentDetailsResponse?>? details,

  /// Gets or sets the machine assessment ARM ID for VM fallback.
  final pulumi.Input<String?>? fallbackMachineAssessmentArmId,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the scope of assessment.
  final pulumi.Input<ScopeResponse?>? scope,

  /// Gets or sets the settings for the assessment.
  final pulumi.Input<WebAppAssessmentSettingsResponse?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            AssessmentDetailsResponse,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'fallbackMachineAssessmentArmId': ?fallbackMachineAssessmentArmId,
      'provisioningState': provisioningState,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeResponse,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            WebAppAssessmentSettingsResponse,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        AssessmentDetailsResponse.fromMap,
      ),
      fallbackMachineAssessmentArmId: pulumi.decodeOptionalInput(
        map['fallbackMachineAssessmentArmId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        ScopeResponse.fromMap,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        WebAppAssessmentSettingsResponse.fromMap,
      ),
    );
  }
}
