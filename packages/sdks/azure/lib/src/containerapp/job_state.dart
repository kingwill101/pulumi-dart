// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_event_trigger_config.dart';
import 'job_identity.dart';
import 'job_manual_trigger_config.dart';
import 'job_registry.dart';
import 'job_schedule_trigger_config.dart';
import 'job_secret.dart';
import 'job_template.dart';

/// Input properties used for looking up and filtering Job resources.
class const JobState({
  /// The ID of the Container App Environment in which to create the Container App Job. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? containerAppEnvironmentId,

  /// The endpoint for the Container App Job event stream.
  final pulumi.Input<String?>? eventStreamEndpoint,

  /// A `eventTriggerConfig` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<JobEventTriggerConfig?>? eventTriggerConfig,

  /// A `identity` block as defined below.
  final pulumi.Input<JobIdentity?>? identity,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `manualTriggerConfig` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<JobManualTriggerConfig?>? manualTriggerConfig,

  /// Specifies the name of the Container App Job resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of the Public IP Addresses which the Container App uses for outbound network access.
  final pulumi.Input<List<String>?>? outboundIpAddresses,

  /// One or more `registry` blocks as defined below.
  final pulumi.Input<List<JobRegistry>?>? registries,

  /// The maximum number of times a replica is allowed to retry.
  final pulumi.Input<int?>? replicaRetryLimit,

  /// The maximum number of seconds a replica is allowed to run.
  final pulumi.Input<int?>? replicaTimeoutInSeconds,

  /// The name of the resource group in which to create the Container App Job. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `scheduleTriggerConfig` block as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Only one of `manualTriggerConfig`, `eventTriggerConfig` or `scheduleTriggerConfig` can be specified.
  final pulumi.Input<JobScheduleTriggerConfig?>? scheduleTriggerConfig,

  /// One or more `secret` blocks as defined below.
  final pulumi.Input<List<JobSecret>?>? secrets,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `template` block as defined below.
  final pulumi.Input<JobTemplate?>? template,

  /// The name of the workload profile to use for the Container App Job.
  final pulumi.Input<String?>? workloadProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppEnvironmentId': ?containerAppEnvironmentId,
      'eventStreamEndpoint': ?eventStreamEndpoint,
      'eventTriggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobEventTriggerConfig,
            Map<String, dynamic>
          >(eventTriggerConfig, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            JobIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'manualTriggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobManualTriggerConfig,
            Map<String, dynamic>
          >(manualTriggerConfig, (value) => value.toMap()),
      'name': ?name,
      'outboundIpAddresses': ?outboundIpAddresses,
      'registries':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobRegistry>,
            List<Map<String, dynamic>>
          >(
            registries,
            (value) =>
                pulumi.Input.encodeList<JobRegistry, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'replicaRetryLimit': ?replicaRetryLimit,
      'replicaTimeoutInSeconds': ?replicaTimeoutInSeconds,
      'resourceGroupName': ?resourceGroupName,
      'scheduleTriggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobScheduleTriggerConfig,
            Map<String, dynamic>
          >(scheduleTriggerConfig, (value) => value.toMap()),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) => pulumi.Input.encodeList<JobSecret, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'tags': ?tags,
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplate,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'workloadProfileName': ?workloadProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppEnvironmentId: pulumi.decodeOptionalInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      eventStreamEndpoint: pulumi.decodeOptionalInput(
        map['eventStreamEndpoint'],
        pulumi.decodeString,
      ),
      eventTriggerConfig: pulumi.decodeOptionalObjectInput(
        map['eventTriggerConfig'],
        JobEventTriggerConfig.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        JobIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      manualTriggerConfig: pulumi.decodeOptionalObjectInput(
        map['manualTriggerConfig'],
        JobManualTriggerConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundIpAddresses: pulumi.decodeOptionalInput(
        map['outboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      registries: pulumi.decodeOptionalInput(
        map['registries'],
        (value) => pulumi.decodeObjectList(value, JobRegistry.fromMap),
      ),
      replicaRetryLimit: pulumi.decodeOptionalInput(
        map['replicaRetryLimit'],
        pulumi.decodeInt,
      ),
      replicaTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['replicaTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduleTriggerConfig: pulumi.decodeOptionalObjectInput(
        map['scheduleTriggerConfig'],
        JobScheduleTriggerConfig.fromMap,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, JobSecret.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        JobTemplate.fromMap,
      ),
      workloadProfileName: pulumi.decodeOptionalInput(
        map['workloadProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
