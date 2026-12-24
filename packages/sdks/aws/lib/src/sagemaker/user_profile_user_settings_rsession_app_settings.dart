// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_profile_user_settings_rsession_app_settings_custom_image.dart';
import 'user_profile_user_settings_rsession_app_settings_default_resource_spec.dart';

class const UserProfileUserSettingsRSessionAppSettings({
  /// A list of custom SageMaker AI images that are configured to run as a KernelGateway app. see Custom Image below.
  final pulumi.Input<
    List<UserProfileUserSettingsRSessionAppSettingsCustomImage>?
  >?
  customImages,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. see Default Resource Spec below.
  final pulumi.Input<
    UserProfileUserSettingsRSessionAppSettingsDefaultResourceSpec?
  >?
  defaultResourceSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProfileUserSettingsRSessionAppSettingsCustomImage>,
            List<Map<String, dynamic>>
          >(
            customImages,
            (value) =>
                pulumi.Input.encodeList<
                  UserProfileUserSettingsRSessionAppSettingsCustomImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsRSessionAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customImages: pulumi.decodeOptionalInput(
        map['customImages'],
        (value) => pulumi.decodeObjectList(
          value,
          UserProfileUserSettingsRSessionAppSettingsCustomImage.fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeOptionalObjectInput(
        map['defaultResourceSpec'],
        UserProfileUserSettingsRSessionAppSettingsDefaultResourceSpec.fromMap,
      ),
    );
  }
}
