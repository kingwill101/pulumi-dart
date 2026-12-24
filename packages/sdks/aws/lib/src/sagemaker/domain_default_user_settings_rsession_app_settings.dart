// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_user_settings_rsession_app_settings_custom_image.dart';
import 'domain_default_user_settings_rsession_app_settings_default_resource_spec.dart';

class const DomainDefaultUserSettingsRSessionAppSettings({
  /// A list of custom SageMaker AI images that are configured to run as a RSession app. see `customImage` Block below.
  final pulumi.Input<
    List<DomainDefaultUserSettingsRSessionAppSettingsCustomImage>?
  >?
  customImages,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. see `defaultResourceSpec` Block above.
  final pulumi.Input<
    DomainDefaultUserSettingsRSessionAppSettingsDefaultResourceSpec?
  >?
  defaultResourceSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDefaultUserSettingsRSessionAppSettingsCustomImage>,
            List<Map<String, dynamic>>
          >(
            customImages,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDefaultUserSettingsRSessionAppSettingsCustomImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsRSessionAppSettingsDefaultResourceSpec,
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
          DomainDefaultUserSettingsRSessionAppSettingsCustomImage.fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeOptionalObjectInput(
        map['defaultResourceSpec'],
        DomainDefaultUserSettingsRSessionAppSettingsDefaultResourceSpec.fromMap,
      ),
    );
  }
}
