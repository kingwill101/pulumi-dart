// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_storage_config_storage_config.dart';

/// Input properties used for looking up and filtering InstanceStorageConfig resources.
class const InstanceStorageConfigState({
  /// The existing association identifier that uniquely identifies the resource type and storage config for the given instance ID.
  final pulumi.Input<String?>? associationId,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final pulumi.Input<String?>? instanceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A valid resource type. Valid Values: `AGENT_EVENTS` | `ATTACHMENTS` | `CALL_RECORDINGS` | `CHAT_TRANSCRIPTS` | `CONTACT_EVALUATIONS` | `CONTACT_TRACE_RECORDS` | `EMAIL_MESSAGES` | `MEDIA_STREAMS` | `REAL_TIME_CONTACT_ANALYSIS_CHAT_SEGMENTS` | `REAL_TIME_CONTACT_ANALYSIS_SEGMENTS` | `REAL_TIME_CONTACT_ANALYSIS_VOICE_SEGMENTS` | `SCHEDULED_REPORTS` | `SCREEN_RECORDINGS`.
  final pulumi.Input<String?>? resourceType,

  /// Specifies the storage configuration options for the Connect Instance. Documented below.
  final pulumi.Input<InstanceStorageConfigStorageConfig?>? storageConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationId': ?associationId,
      'instanceId': ?instanceId,
      'region': ?region,
      'resourceType': ?resourceType,
      'storageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStorageConfigStorageConfig,
            Map<String, dynamic>
          >(storageConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      storageConfig: pulumi.decodeOptionalObjectInput(
        map['storageConfig'],
        InstanceStorageConfigStorageConfig.fromMap,
      ),
    );
  }
}
