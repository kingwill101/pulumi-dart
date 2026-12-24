// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_storage_setting_properties.dart';

/// {@template pulumi_security_defender_for_storage_args_doc}
/// The set of arguments for DefenderForStorage.
/// {@endtemplate}
/// {@macro pulumi_security_defender_for_storage_args_doc}
class const DefenderForStorageArgs({
  /// Defender for Storage resource properties.
  final pulumi.Input<DefenderForStorageSettingProperties?>? properties,

  /// The identifier of the resource.
  required final pulumi.Input<String> resourceId,

  /// Defender for Storage setting name.
  final pulumi.Input<String?>? settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForStorageSettingProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceId': resourceId,
      'settingName': ?settingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DefenderForStorageSettingProperties.fromMap,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      settingName: pulumi.decodeOptionalInput(
        map['settingName'],
        pulumi.decodeString,
      ),
    );
  }
}
