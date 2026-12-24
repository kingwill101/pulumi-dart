// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_space_settings_space_storage_settings_default_ebs_storage_settings.dart';

class const DomainDefaultSpaceSettingsSpaceStorageSettings({
  /// The default EBS storage settings for a private space. See `defaultEbsStorageSettings` Block below.
  final pulumi.Input<
    DomainDefaultSpaceSettingsSpaceStorageSettingsDefaultEbsStorageSettings?
  >?
  defaultEbsStorageSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultEbsStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsSpaceStorageSettingsDefaultEbsStorageSettings,
            Map<String, dynamic>
          >(defaultEbsStorageSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultEbsStorageSettings: pulumi.decodeOptionalObjectInput(
        map['defaultEbsStorageSettings'],
        DomainDefaultSpaceSettingsSpaceStorageSettingsDefaultEbsStorageSettings
            .fromMap,
      ),
    );
  }
}
