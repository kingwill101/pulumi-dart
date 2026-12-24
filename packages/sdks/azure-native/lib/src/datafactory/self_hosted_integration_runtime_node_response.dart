// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of Self-hosted integration runtime node.
class const SelfHostedIntegrationRuntimeNodeResponse({
  /// The integration runtime capabilities dictionary
  required final pulumi.Input<Map<String, String>> capabilities,

  /// Maximum concurrent jobs on the integration runtime node.
  required final pulumi.Input<int> concurrentJobsLimit,

  /// The time at which the integration runtime will expire in ISO8601 format.
  required final pulumi.Input<String> expiryTime,

  /// URI for the host machine of the integration runtime.
  required final pulumi.Input<String> hostServiceUri,

  /// Indicates whether this node is the active dispatcher for integration runtime requests.
  required final pulumi.Input<bool> isActiveDispatcher,

  /// The most recent time at which the integration runtime was connected in ISO8601 format.
  required final pulumi.Input<String> lastConnectTime,

  /// The last time for the integration runtime node update end.
  required final pulumi.Input<String> lastEndUpdateTime,

  /// The time the node last started up.
  required final pulumi.Input<String> lastStartTime,

  /// The last time for the integration runtime node update start.
  required final pulumi.Input<String> lastStartUpdateTime,

  /// The integration runtime node last stop time.
  required final pulumi.Input<String> lastStopTime,

  /// The result of the last integration runtime node update.
  required final pulumi.Input<String> lastUpdateResult,

  /// Machine name of the integration runtime node.
  required final pulumi.Input<String> machineName,

  /// The maximum concurrent jobs in this integration runtime.
  required final pulumi.Input<int> maxConcurrentJobs,

  /// Name of the integration runtime node.
  required final pulumi.Input<String> nodeName,

  /// The time at which the integration runtime node was registered in ISO8601 format.
  required final pulumi.Input<String> registerTime,

  /// Status of the integration runtime node.
  required final pulumi.Input<String> status,

  /// Version of the integration runtime node.
  required final pulumi.Input<String> version,

  /// Status of the integration runtime node version.
  required final pulumi.Input<String> versionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': capabilities,
      'concurrentJobsLimit': concurrentJobsLimit,
      'expiryTime': expiryTime,
      'hostServiceUri': hostServiceUri,
      'isActiveDispatcher': isActiveDispatcher,
      'lastConnectTime': lastConnectTime,
      'lastEndUpdateTime': lastEndUpdateTime,
      'lastStartTime': lastStartTime,
      'lastStartUpdateTime': lastStartUpdateTime,
      'lastStopTime': lastStopTime,
      'lastUpdateResult': lastUpdateResult,
      'machineName': machineName,
      'maxConcurrentJobs': maxConcurrentJobs,
      'nodeName': nodeName,
      'registerTime': registerTime,
      'status': status,
      'version': version,
      'versionStatus': versionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      concurrentJobsLimit: pulumi.decodeInput(
        map['concurrentJobsLimit'],
        pulumi.decodeInt,
      ),
      expiryTime: pulumi.decodeInput(map['expiryTime'], pulumi.decodeString),
      hostServiceUri: pulumi.decodeInput(
        map['hostServiceUri'],
        pulumi.decodeString,
      ),
      isActiveDispatcher: pulumi.decodeInput(
        map['isActiveDispatcher'],
        pulumi.decodeBool,
      ),
      lastConnectTime: pulumi.decodeInput(
        map['lastConnectTime'],
        pulumi.decodeString,
      ),
      lastEndUpdateTime: pulumi.decodeInput(
        map['lastEndUpdateTime'],
        pulumi.decodeString,
      ),
      lastStartTime: pulumi.decodeInput(
        map['lastStartTime'],
        pulumi.decodeString,
      ),
      lastStartUpdateTime: pulumi.decodeInput(
        map['lastStartUpdateTime'],
        pulumi.decodeString,
      ),
      lastStopTime: pulumi.decodeInput(
        map['lastStopTime'],
        pulumi.decodeString,
      ),
      lastUpdateResult: pulumi.decodeInput(
        map['lastUpdateResult'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      maxConcurrentJobs: pulumi.decodeInput(
        map['maxConcurrentJobs'],
        pulumi.decodeInt,
      ),
      nodeName: pulumi.decodeInput(map['nodeName'], pulumi.decodeString),
      registerTime: pulumi.decodeInput(
        map['registerTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      versionStatus: pulumi.decodeInput(
        map['versionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
