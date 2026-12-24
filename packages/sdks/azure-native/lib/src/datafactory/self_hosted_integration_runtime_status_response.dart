// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_integration_runtime_response.dart';
import 'self_hosted_integration_runtime_node_response.dart';

/// Self-hosted integration runtime status.
class const SelfHostedIntegrationRuntimeStatusResponse({
  /// Whether Self-hosted integration runtime auto update has been turned on.
  required final pulumi.Input<String> autoUpdate,

  /// The estimated time when the self-hosted integration runtime will be updated.
  required final pulumi.Input<String> autoUpdateETA,

  /// Object with additional information about integration runtime capabilities.
  required final pulumi.Input<Map<String, String>> capabilities,

  /// The time at which the integration runtime was created, in ISO8601 format.
  required final pulumi.Input<String> createTime,

  /// The data factory name which the integration runtime belong to.
  required final pulumi.Input<String> dataFactoryName,

  /// It is used to set the encryption mode for node-node communication channel (when more than 2 self-hosted integration runtime nodes exist).
  required final pulumi.Input<String> internalChannelEncryption,

  /// The latest version on download center.
  required final pulumi.Input<String> latestVersion,

  /// The list of linked integration runtimes that are created to share with this integration runtime.
  final pulumi.Input<List<LinkedIntegrationRuntimeResponse>?>? links,

  /// The local time zone offset in hours.
  required final pulumi.Input<String> localTimeZoneOffset,

  /// The list of nodes for this integration runtime.
  final pulumi.Input<List<SelfHostedIntegrationRuntimeNodeResponse>?>? nodes,

  /// The version that the integration runtime is going to update to.
  required final pulumi.Input<String> pushedVersion,

  /// The date at which the integration runtime will be scheduled to update, in ISO8601 format.
  required final pulumi.Input<String> scheduledUpdateDate,

  /// An alternative option to ensure interactive authoring function when your self-hosted integration runtime is unable to establish a connection with Azure Relay.
  required final pulumi.Input<bool> selfContainedInteractiveAuthoringEnabled,

  /// The URLs for the services used in integration runtime backend service.
  required final pulumi.Input<List<String>> serviceUrls,

  /// The state of integration runtime.
  required final pulumi.Input<String> state,

  /// The task queue id of the integration runtime.
  required final pulumi.Input<String> taskQueueId,

  /// The type of integration runtime.
  /// Expected value is 'SelfHosted'.
  required final pulumi.Input<String> type,

  /// The time in the date scheduled by service to update the integration runtime, e.g., PT03H is 3 hours
  required final pulumi.Input<String> updateDelayOffset,

  /// Version of the integration runtime.
  required final pulumi.Input<String> version,

  /// Status of the integration runtime version.
  required final pulumi.Input<String> versionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpdate': autoUpdate,
      'autoUpdateETA': autoUpdateETA,
      'capabilities': capabilities,
      'createTime': createTime,
      'dataFactoryName': dataFactoryName,
      'internalChannelEncryption': internalChannelEncryption,
      'latestVersion': latestVersion,
      'links':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedIntegrationRuntimeResponse>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedIntegrationRuntimeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localTimeZoneOffset': localTimeZoneOffset,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SelfHostedIntegrationRuntimeNodeResponse>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  SelfHostedIntegrationRuntimeNodeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pushedVersion': pushedVersion,
      'scheduledUpdateDate': scheduledUpdateDate,
      'selfContainedInteractiveAuthoringEnabled':
          selfContainedInteractiveAuthoringEnabled,
      'serviceUrls': serviceUrls,
      'state': state,
      'taskQueueId': taskQueueId,
      'type': type,
      'updateDelayOffset': updateDelayOffset,
      'version': version,
      'versionStatus': versionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpdate: pulumi.decodeInput(map['autoUpdate'], pulumi.decodeString),
      autoUpdateETA: pulumi.decodeInput(
        map['autoUpdateETA'],
        pulumi.decodeString,
      ),
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dataFactoryName: pulumi.decodeInput(
        map['dataFactoryName'],
        pulumi.decodeString,
      ),
      internalChannelEncryption: pulumi.decodeInput(
        map['internalChannelEncryption'],
        pulumi.decodeString,
      ),
      latestVersion: pulumi.decodeInput(
        map['latestVersion'],
        pulumi.decodeString,
      ),
      links: pulumi.decodeOptionalInput(
        map['links'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkedIntegrationRuntimeResponse.fromMap,
        ),
      ),
      localTimeZoneOffset: pulumi.decodeInput(
        map['localTimeZoneOffset'],
        pulumi.decodeString,
      ),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(
          value,
          SelfHostedIntegrationRuntimeNodeResponse.fromMap,
        ),
      ),
      pushedVersion: pulumi.decodeInput(
        map['pushedVersion'],
        pulumi.decodeString,
      ),
      scheduledUpdateDate: pulumi.decodeInput(
        map['scheduledUpdateDate'],
        pulumi.decodeString,
      ),
      selfContainedInteractiveAuthoringEnabled: pulumi.decodeInput(
        map['selfContainedInteractiveAuthoringEnabled'],
        pulumi.decodeBool,
      ),
      serviceUrls: pulumi.decodeInput(
        map['serviceUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskQueueId: pulumi.decodeInput(map['taskQueueId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updateDelayOffset: pulumi.decodeInput(
        map['updateDelayOffset'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      versionStatus: pulumi.decodeInput(
        map['versionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
