// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_task_agent_setting.dart';
import 'registry_task_base_image_trigger.dart';
import 'registry_task_docker_step.dart';
import 'registry_task_encoded_step.dart';
import 'registry_task_file_step.dart';
import 'registry_task_identity.dart';
import 'registry_task_platform.dart';
import 'registry_task_registry_credential.dart';
import 'registry_task_source_trigger.dart';
import 'registry_task_timer_trigger.dart';

/// {@template pulumi_containerservice_registry_task_registry_task_args_doc}
/// The set of arguments for RegistryTask.
/// {@endtemplate}
/// {@macro pulumi_containerservice_registry_task_registry_task_args_doc}
class const RegistryTaskArgs({
  /// The name of the dedicated Container Registry Agent Pool for this Container Registry Task.
  final pulumi.Input<String?>? agentPoolName,

  /// A `agentSetting` block as defined below.
  ///
  /// &gt; **Note:** Only one of `agentPoolName` and `agentSetting` can be specified.
  final pulumi.Input<RegistryTaskAgentSetting?>? agentSetting,

  /// A `baseImageTrigger` block as defined below.
  final pulumi.Input<RegistryTaskBaseImageTrigger?>? baseImageTrigger,

  /// The ID of the Container Registry that this Container Registry Task resides in. Changing this forces a new Container Registry Task to be created.
  required final pulumi.Input<String> containerRegistryId,

  /// A `dockerStep` block as defined below.
  final pulumi.Input<RegistryTaskDockerStep?>? dockerStep,

  /// Should this Container Registry Task be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A `encodedStep` block as defined below.
  final pulumi.Input<RegistryTaskEncodedStep?>? encodedStep,

  /// A `fileStep` block as defined below.
  ///
  /// &gt; **Note:** For non-system task (when `isSystemTask` is set to `false`), one and only one of the `dockerStep`, `encodedStep` and `fileStep` should be specified.
  final pulumi.Input<RegistryTaskFileStep?>? fileStep,

  /// An `identity` block as defined below.
  final pulumi.Input<RegistryTaskIdentity?>? identity,

  /// Whether this Container Registry Task is a system task. Changing this forces a new Container Registry Task to be created. Defaults to `false`.
  final pulumi.Input<bool?>? isSystemTask,
  final pulumi.Input<String?>? logTemplate,

  /// The name which should be used for this Container Registry Task. Changing this forces a new Container Registry Task to be created.
  final pulumi.Input<String?>? name,

  /// A `platform` block as defined below.
  ///
  /// &gt; **Note:** The `platform` is required for non-system task (when `isSystemTask` is set to `false`).
  final pulumi.Input<RegistryTaskPlatform?>? platform,
  final pulumi.Input<RegistryTaskRegistryCredential?>? registryCredential,

  /// One or more `sourceTrigger` blocks as defined below.
  final pulumi.Input<List<RegistryTaskSourceTrigger>?>? sourceTriggers,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<int?>? timeoutInSeconds,

  /// One or more `timerTrigger` blocks as defined below.
  final pulumi.Input<List<RegistryTaskTimerTrigger>?>? timerTriggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolName': ?agentPoolName,
      'agentSetting':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskAgentSetting,
            Map<String, dynamic>
          >(agentSetting, (value) => value.toMap()),
      'baseImageTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskBaseImageTrigger,
            Map<String, dynamic>
          >(baseImageTrigger, (value) => value.toMap()),
      'containerRegistryId': containerRegistryId,
      'dockerStep':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskDockerStep,
            Map<String, dynamic>
          >(dockerStep, (value) => value.toMap()),
      'enabled': ?enabled,
      'encodedStep':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskEncodedStep,
            Map<String, dynamic>
          >(encodedStep, (value) => value.toMap()),
      'fileStep':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskFileStep,
            Map<String, dynamic>
          >(fileStep, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'isSystemTask': ?isSystemTask,
      'logTemplate': ?logTemplate,
      'name': ?name,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskPlatform,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'registryCredential':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTaskRegistryCredential,
            Map<String, dynamic>
          >(registryCredential, (value) => value.toMap()),
      'sourceTriggers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryTaskSourceTrigger>,
            List<Map<String, dynamic>>
          >(
            sourceTriggers,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryTaskSourceTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'timeoutInSeconds': ?timeoutInSeconds,
      'timerTriggers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryTaskTimerTrigger>,
            List<Map<String, dynamic>>
          >(
            timerTriggers,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryTaskTimerTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolName: pulumi.decodeOptionalInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      agentSetting: pulumi.decodeOptionalObjectInput(
        map['agentSetting'],
        RegistryTaskAgentSetting.fromMap,
      ),
      baseImageTrigger: pulumi.decodeOptionalObjectInput(
        map['baseImageTrigger'],
        RegistryTaskBaseImageTrigger.fromMap,
      ),
      containerRegistryId: pulumi.decodeInput(
        map['containerRegistryId'],
        pulumi.decodeString,
      ),
      dockerStep: pulumi.decodeOptionalObjectInput(
        map['dockerStep'],
        RegistryTaskDockerStep.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encodedStep: pulumi.decodeOptionalObjectInput(
        map['encodedStep'],
        RegistryTaskEncodedStep.fromMap,
      ),
      fileStep: pulumi.decodeOptionalObjectInput(
        map['fileStep'],
        RegistryTaskFileStep.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        RegistryTaskIdentity.fromMap,
      ),
      isSystemTask: pulumi.decodeOptionalInput(
        map['isSystemTask'],
        pulumi.decodeBool,
      ),
      logTemplate: pulumi.decodeOptionalInput(
        map['logTemplate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        RegistryTaskPlatform.fromMap,
      ),
      registryCredential: pulumi.decodeOptionalObjectInput(
        map['registryCredential'],
        RegistryTaskRegistryCredential.fromMap,
      ),
      sourceTriggers: pulumi.decodeOptionalInput(
        map['sourceTriggers'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryTaskSourceTrigger.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      timerTriggers: pulumi.decodeOptionalInput(
        map['timerTriggers'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryTaskTimerTrigger.fromMap),
      ),
    );
  }
}
