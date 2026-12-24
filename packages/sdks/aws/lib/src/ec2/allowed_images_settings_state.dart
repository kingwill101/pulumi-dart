// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_images_settings_image_criterion.dart';

/// Input properties used for looking up and filtering AllowedImagesSettings resources.
class const AllowedImagesSettingsState({
  /// List of image criteria. Maximum of 10 criterion blocks allowed. See `imageCriterion` below.
  final pulumi.Input<List<AllowedImagesSettingsImageCriterion>?>?
  imageCriterions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the allowed images settings. Valid values are `enabled` or `audit-mode`.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageCriterions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllowedImagesSettingsImageCriterion>,
            List<Map<String, dynamic>>
          >(
            imageCriterions,
            (value) =>
                pulumi.Input.encodeList<
                  AllowedImagesSettingsImageCriterion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageCriterions: pulumi.decodeOptionalInput(
        map['imageCriterions'],
        (value) => pulumi.decodeObjectList(
          value,
          AllowedImagesSettingsImageCriterion.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
