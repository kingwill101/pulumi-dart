// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_organization_settings_organization_settings_args_doc}
/// The set of arguments for OrganizationSettings.
/// {@endtemplate}
/// {@macro pulumi_logging_organization_settings_organization_settings_args_doc}
class const OrganizationSettingsArgs({
  /// If set to true, the _Default sink in newly created projects and folders will created in a disabled state. This can be used to automatically disable log storage if there is already an aggregated sink configured in the hierarchy. The _Default sink can be re-enabled manually if needed.
  final pulumi.Input<bool?>? disableDefaultSink,

  /// The resource name for the configured Cloud KMS key.
  final pulumi.Input<String?>? kmsKeyName,

  /// The organization for which to retrieve or configure settings.
  required final pulumi.Input<String> organization,

  /// The storage location that Cloud Logging will use to create new resources when a location is needed but not explicitly provided.
  final pulumi.Input<String?>? storageLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableDefaultSink': ?disableDefaultSink,
      'kmsKeyName': ?kmsKeyName,
      'organization': organization,
      'storageLocation': ?storageLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableDefaultSink: pulumi.decodeOptionalInput(
        map['disableDefaultSink'],
        pulumi.decodeBool,
      ),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      storageLocation: pulumi.decodeOptionalInput(
        map['storageLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
