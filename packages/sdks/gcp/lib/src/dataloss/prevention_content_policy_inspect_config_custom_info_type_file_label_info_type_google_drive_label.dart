// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_custom_info_type_file_label_info_type_google_drive_label_label_fields_to_match.dart';

class const PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeGoogleDriveLabel({
  /// The field values of the Google Drive label to match.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeGoogleDriveLabelLabelFieldsToMatch
    >?
  >?
  labelFieldsToMatches,

  /// The label ID of the Google Drive label.
  required final pulumi.Input<String> labelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelFieldsToMatches':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeGoogleDriveLabelLabelFieldsToMatch
            >,
            List<Map<String, dynamic>>
          >(
            labelFieldsToMatches,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeGoogleDriveLabelLabelFieldsToMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labelId': labelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelFieldsToMatches: pulumi.decodeOptionalInput(
        map['labelFieldsToMatches'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyInspectConfigCustomInfoTypeFileLabelInfoTypeGoogleDriveLabelLabelFieldsToMatch
              .fromMap,
        ),
      ),
      labelId: pulumi.decodeInput(map['labelId'], pulumi.decodeString),
    );
  }
}
