// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_images_settings_image_criterion.dart';

/// {@template pulumi_ec2_allowed_images_settings_allowed_images_settings_args_doc}
/// The set of arguments for AllowedImagesSettings.
/// {@endtemplate}
/// {@macro pulumi_ec2_allowed_images_settings_allowed_images_settings_args_doc}
class const AllowedImagesSettingsArgs({
  /// List of image criteria. Maximum of 10 criterion blocks allowed. See `imageCriterion` below.
  final pulumi.Input<List<AllowedImagesSettingsImageCriterion>?>?
  imageCriterions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the allowed images settings. Valid values are `enabled` or `audit-mode`.
  required final pulumi.Input<String> state,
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
      'state': state,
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
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
