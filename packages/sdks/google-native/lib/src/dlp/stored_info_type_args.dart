// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_stored_info_type_config.dart';

/// {@template pulumi_dlp_v2_stored_info_type_args_doc}
/// The set of arguments for StoredInfoType.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_stored_info_type_args_doc}
class const StoredInfoTypeArgs({
  /// Configuration of the storedInfoType to create.
  required final pulumi.Input<GooglePrivacyDlpV2StoredInfoTypeConfig> config,

  /// Deprecated. This field has no effect.
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// The storedInfoType ID can contain uppercase and lowercase letters, numbers, and hyphens; that is, it must match the regular expression: `[a-zA-Z\d-_]+`. The maximum length is 100 characters. Can be empty to allow the system to generate one.
  final pulumi.Input<String?>? storedInfoTypeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2StoredInfoTypeConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'storedInfoTypeId': ?storedInfoTypeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GooglePrivacyDlpV2StoredInfoTypeConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      storedInfoTypeId: pulumi.decodeOptionalInput(
        map['storedInfoTypeId'],
        pulumi.decodeString,
      ),
    );
  }
}
