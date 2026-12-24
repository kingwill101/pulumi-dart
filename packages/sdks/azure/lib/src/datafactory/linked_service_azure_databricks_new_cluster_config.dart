// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinkedServiceAzureDatabricksNewClusterConfig({
  /// Spark version of a the cluster.
  required final pulumi.Input<String> clusterVersion,

  /// Tags for the cluster resource.
  final pulumi.Input<Map<String, String>?>? customTags,

  /// Driver node type for the cluster.
  final pulumi.Input<String?>? driverNodeType,

  /// User defined initialization scripts for the cluster.
  final pulumi.Input<List<String>?>? initScripts,

  /// Location to deliver Spark driver, worker, and event logs.
  final pulumi.Input<String?>? logDestination,

  /// Specifies the maximum number of worker nodes. It should be between 1 and 25000.
  final pulumi.Input<int?>? maxNumberOfWorkers,

  /// Specifies the minimum number of worker nodes. It should be between 1 and 25000. It defaults to `1`.
  final pulumi.Input<int?>? minNumberOfWorkers,

  /// Node type for the new cluster.
  required final pulumi.Input<String> nodeType,

  /// User-specified Spark configuration variables key-value pairs.
  final pulumi.Input<Map<String, String>?>? sparkConfig,

  /// User-specified Spark environment variables key-value pairs.
  final pulumi.Input<Map<String, String>?>? sparkEnvironmentVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterVersion': clusterVersion,
      'customTags': ?customTags,
      'driverNodeType': ?driverNodeType,
      'initScripts': ?initScripts,
      'logDestination': ?logDestination,
      'maxNumberOfWorkers': ?maxNumberOfWorkers,
      'minNumberOfWorkers': ?minNumberOfWorkers,
      'nodeType': nodeType,
      'sparkConfig': ?sparkConfig,
      'sparkEnvironmentVariables': ?sparkEnvironmentVariables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterVersion: pulumi.decodeInput(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      customTags: pulumi.decodeOptionalInput(
        map['customTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      driverNodeType: pulumi.decodeOptionalInput(
        map['driverNodeType'],
        pulumi.decodeString,
      ),
      initScripts: pulumi.decodeOptionalInput(
        map['initScripts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logDestination: pulumi.decodeOptionalInput(
        map['logDestination'],
        pulumi.decodeString,
      ),
      maxNumberOfWorkers: pulumi.decodeOptionalInput(
        map['maxNumberOfWorkers'],
        pulumi.decodeInt,
      ),
      minNumberOfWorkers: pulumi.decodeOptionalInput(
        map['minNumberOfWorkers'],
        pulumi.decodeInt,
      ),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
      sparkConfig: pulumi.decodeOptionalInput(
        map['sparkConfig'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sparkEnvironmentVariables: pulumi.decodeOptionalInput(
        map['sparkEnvironmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
