// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_user_settings_tensor_board_app_settings_default_resource_spec.dart';

class const DomainDefaultUserSettingsTensorBoardAppSettings({
  /// Default instance type and the ARN of the SageMaker AI image created on the instance. see `defaultResourceSpec` Block below.
  final pulumi.Input<
    DomainDefaultUserSettingsTensorBoardAppSettingsDefaultResourceSpec?
  >?
  defaultResourceSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultResourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsTensorBoardAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultResourceSpec: pulumi.decodeOptionalObjectInput(
        map['defaultResourceSpec'],
        DomainDefaultUserSettingsTensorBoardAppSettingsDefaultResourceSpec
            .fromMap,
      ),
    );
  }
}
