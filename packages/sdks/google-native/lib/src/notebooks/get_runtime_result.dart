// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_access_config_response.dart';
import 'runtime_metrics_response.dart';
import 'runtime_migration_eligibility_response.dart';
import 'runtime_software_config_response.dart';
import 'virtual_machine_response.dart';

/// Result data returned by getRuntime.
class const GetRuntimeResult({
  /// The config settings for accessing runtime.
  final RuntimeAccessConfigResponse? accessConfig,

  /// Runtime creation time.
  final String? createTime,

  /// Runtime health_state.
  final String? healthState,

  /// Optional. The labels to associate with this Managed Notebook or Runtime. Label **keys** must contain 1 to 63 characters, and must conform to [RFC 1035](https://www.ietf.org/rfc/rfc1035.txt). Label **values** may be empty, but, if present, must contain 1 to 63 characters, and must conform to [RFC 1035](https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a cluster.
  final Map<String, String>? labels,

  /// Contains Runtime daemon metrics such as Service status and JupyterLab stats.
  final RuntimeMetricsResponse? metrics,

  /// Bool indicating whether this notebook has been migrated to a Workbench Instance
  final bool? migrated,

  /// The resource name of the runtime. Format: `projects/{project}/locations/{location}/runtimes/{runtimeId}`
  final String? name,

  /// Checks how feasible a migration from GmN to WbI is.
  final RuntimeMigrationEligibilityResponse? runtimeMigrationEligibility,

  /// The config settings for software inside the runtime.
  final RuntimeSoftwareConfigResponse? softwareConfig,

  /// Runtime state.
  final String? state,

  /// Runtime update time.
  final String? updateTime,

  /// Use a Compute Engine VM image to start the managed notebook instance.
  final VirtualMachineResponse? virtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfig': ?accessConfig?.toMap(),
      'createTime': ?createTime,
      'healthState': ?healthState,
      'labels': ?labels,
      'metrics': ?metrics?.toMap(),
      'migrated': ?migrated,
      'name': ?name,
      'runtimeMigrationEligibility': ?runtimeMigrationEligibility?.toMap(),
      'softwareConfig': ?softwareConfig?.toMap(),
      'state': ?state,
      'updateTime': ?updateTime,
      'virtualMachine': ?virtualMachine?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfig: pulumi.decodeNullableObject(
        map['accessConfig'],
        RuntimeAccessConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      healthState: pulumi.decodeOptional(
        map['healthState'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metrics: pulumi.decodeNullableObject(
        map['metrics'],
        RuntimeMetricsResponse.fromMap,
      ),
      migrated: pulumi.decodeOptional(map['migrated'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      runtimeMigrationEligibility: pulumi.decodeNullableObject(
        map['runtimeMigrationEligibility'],
        RuntimeMigrationEligibilityResponse.fromMap,
      ),
      softwareConfig: pulumi.decodeNullableObject(
        map['softwareConfig'],
        RuntimeSoftwareConfigResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      virtualMachine: pulumi.decodeNullableObject(
        map['virtualMachine'],
        VirtualMachineResponse.fromMap,
      ),
    );
  }
}
