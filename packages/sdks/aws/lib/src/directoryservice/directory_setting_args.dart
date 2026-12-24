// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_setting_timeouts.dart';

/// {@template pulumi_directoryservice_directory_setting_directory_setting_args_doc}
/// The set of arguments for DirectorySetting.
/// {@endtemplate}
/// {@macro pulumi_directoryservice_directory_setting_directory_setting_args_doc}
class const DirectorySettingArgs({
  /// ID of the directory.
  required final pulumi.Input<String> directoryId,

  /// Name of the directory setting. For example, `TLS_1_0`.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<DirectorySettingTimeouts?>? timeouts,

  /// Value of the directory setting. For example, `Disable` or `Enable`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': directoryId,
      'name': ?name,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DirectorySettingTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DirectorySettingTimeouts.fromMap,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
