// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_custom_info_type_file_label_info_type_google_drive_label.dart';
import 'prevention_content_policy_inspect_config_custom_info_type_file_label_info_type_sensitivity_label.dart';

class const PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoType({
  /// Google Drive labels published by Google.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeGoogleDriveLabel?
  >?
  googleDriveLabel,

  /// Sensitivity labels published by Microsoft.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeSensitivityLabel?
  >?
  sensitivityLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleDriveLabel':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeGoogleDriveLabel,
            Map<String, dynamic>
          >(googleDriveLabel, (value) => value.toMap()),
      'sensitivityLabel':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeSensitivityLabel,
            Map<String, dynamic>
          >(sensitivityLabel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleDriveLabel: pulumi.decodeOptionalObjectInput(
        map['googleDriveLabel'],
        PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeGoogleDriveLabel
            .fromMap,
      ),
      sensitivityLabel: pulumi.decodeOptionalObjectInput(
        map['sensitivityLabel'],
        PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeSensitivityLabel
            .fromMap,
      ),
    );
  }
}
