// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_response.dart';
import 'options_response.dart';

/// Specifies the parameters needed for the de-identification of DICOM stores.
class const DicomTagConfigResponse({
  /// Specifies custom tag selections and `Actions` to apply to them. Overrides `options` and `profile`. Conflicting `Actions` are applied in the order given.
  required final pulumi.Input<List<ActionResponse>> actions,

  /// Specifies additional options to apply, overriding the base `profile`.
  required final pulumi.Input<OptionsResponse> options,

  /// Base profile type for handling DICOM tags.
  required final pulumi.Input<String> profileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<ActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<ActionResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'options':
          pulumi.Input.mapInputValue<OptionsResponse, Map<String, dynamic>>(
            options,
            (value) => value.toMap(),
          ),
      'profileType': profileType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, ActionResponse.fromMap),
      ),
      options: pulumi.decodeObjectInput(
        map['options'],
        OptionsResponse.fromMap,
      ),
      profileType: pulumi.decodeInput(map['profileType'], pulumi.decodeString),
    );
  }
}
