// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action.dart';
import 'dicom_tag_config_profile_type.dart';
import 'options.dart';

/// Specifies the parameters needed for the de-identification of DICOM stores.
class const DicomTagConfig({
  /// Specifies custom tag selections and `Actions` to apply to them. Overrides `options` and `profile`. Conflicting `Actions` are applied in the order given.
  final pulumi.Input<List<Action>?>? actions,

  /// Specifies additional options to apply, overriding the base `profile`.
  final pulumi.Input<Options?>? options,

  /// Base profile type for handling DICOM tags.
  final pulumi.Input<DicomTagConfigProfileType?>? profileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Action>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) => pulumi.Input.encodeList<Action, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'options':
          ?pulumi.Input.mapOptionalInputValue<Options, Map<String, dynamic>>(
            options,
            (value) => value.toMap(),
          ),
      'profileType':
          ?pulumi.Input.mapOptionalInputValue<
            DicomTagConfigProfileType,
            String
          >(profileType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, Action.fromMap),
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        Options.fromMap,
      ),
      profileType: pulumi.decodeEnumOptionalInput(
        map['profileType'],
        DicomTagConfigProfileType.fromValue,
      ),
    );
  }
}
