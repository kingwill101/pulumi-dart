// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OrganizationSettings resources.
class const OrganizationSettingsState({
  /// If set to true, the _Default sink in newly created projects and folders will created in a disabled state. This can be used to automatically disable log storage if there is already an aggregated sink configured in the hierarchy. The _Default sink can be re-enabled manually if needed.
  final pulumi.Input<bool?>? disableDefaultSink,

  /// The resource name for the configured Cloud KMS key.
  final pulumi.Input<String?>? kmsKeyName,

  /// The service account that will be used by the Log Router to access your Cloud KMS key.
  final pulumi.Input<String?>? kmsServiceAccountId,

  /// The service account for the given container. Sinks use this service account as their writerIdentity if no custom service account is provided.
  final pulumi.Input<String?>? loggingServiceAccountId,

  /// The resource name of the settings.
  final pulumi.Input<String?>? name,

  /// The organization for which to retrieve or configure settings.
  final pulumi.Input<String?>? organization,

  /// The storage location that Cloud Logging will use to create new resources when a location is needed but not explicitly provided.
  final pulumi.Input<String?>? storageLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableDefaultSink': ?disableDefaultSink,
      'kmsKeyName': ?kmsKeyName,
      'kmsServiceAccountId': ?kmsServiceAccountId,
      'loggingServiceAccountId': ?loggingServiceAccountId,
      'name': ?name,
      'organization': ?organization,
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
      kmsServiceAccountId: pulumi.decodeOptionalInput(
        map['kmsServiceAccountId'],
        pulumi.decodeString,
      ),
      loggingServiceAccountId: pulumi.decodeOptionalInput(
        map['loggingServiceAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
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
