// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workstation_config_allowed_port.dart';
import 'workstation_config_container.dart';
import 'workstation_config_encryption_key.dart';
import 'workstation_config_ephemeral_directory.dart';
import 'workstation_config_host.dart';
import 'workstation_config_persistent_directory.dart';
import 'workstation_config_readiness_check.dart';

/// {@template pulumi_workstations_workstation_config_workstation_config_args_doc}
/// The set of arguments for WorkstationConfig.
/// {@endtemplate}
/// {@macro pulumi_workstations_workstation_config_workstation_config_args_doc}
class const WorkstationConfigArgs({
  /// A list of port ranges specifying single ports or ranges of ports that are externally accessible in the workstation. Allowed ports must be one of 22, 80, or within range 1024-65535. If not specified defaults to ports 22, 80, and ports 1024-65535.
  /// Structure is documented below.
  final pulumi.Input<List<WorkstationConfigAllowedPort>?>? allowedPorts,

  /// Client-specified annotations. This is distinct from labels.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Container that will be run for each workstation using this configuration when that workstation is started.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigContainer?>? container,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Disables support for plain TCP connections in the workstation. By default the service supports TCP connections via a websocket relay. Setting this option to true disables that relay, which prevents the usage of services that require plain tcp connections, such as ssh. When enabled, all communication must occur over https or wss.
  final pulumi.Input<bool?>? disableTcpConnections,

  /// Human-readable name for this resource.
  final pulumi.Input<String?>? displayName,

  /// Whether to enable Linux `auditd` logging on the workstation. When enabled, a service account must also be specified that has `logging.buckets.write` permission on the project. Operating system audit logging is distinct from Cloud Audit Logs.
  final pulumi.Input<bool?>? enableAuditAgent,

  /// Encrypts resources of this workstation configuration using a customer-managed encryption key.
  /// If specified, the boot disk of the Compute Engine instance and the persistent disk are encrypted using this encryption key. If this field is not set, the disks are encrypted using a generated key. Customer-managed encryption keys do not protect disk metadata.
  /// If the customer-managed encryption key is rotated, when the workstation instance is stopped, the system attempts to recreate the persistent disk with the new version of the key. Be sure to keep older versions of the key until the persistent disk is recreated. Otherwise, data on the persistent disk will be lost.
  /// If the encryption key is revoked, the workstation session will automatically be stopped within 7 hours.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigEncryptionKey?>? encryptionKey,

  /// Ephemeral directories which won't persist across workstation sessions.
  /// Structure is documented below.
  final pulumi.Input<List<WorkstationConfigEphemeralDirectory>?>?
  ephemeralDirectories,

  /// Runtime host for a workstation.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigHost?>? host,

  /// (Optional, Beta)
  /// The action to take when the workstation has been idle for the duration specified in idle_timeout.
  /// Defaults to STOP.
  /// Default value is `STOP`.
  /// Possible values are: `STOP`, `SUSPEND`.
  final pulumi.Input<String?>? idleAction,

  /// How long to wait before automatically stopping an instance that hasn't recently received any user traffic. A value of 0 indicates that this instance should never time out from idleness. Defaults to 20 minutes.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? idleTimeout,

  /// Client-specified labels that are applied to the resource and that are also propagated to the underlying Compute Engine resources.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where the workstation cluster config should reside.
  required final pulumi.Input<String> location,

  /// Maximum number of workstations under this configuration a user can have workstations.workstation.use permission on. Only enforced on CreateWorkstation API calls on the user issuing the API request.
  final pulumi.Input<int?>? maxUsableWorkstations,

  /// Directories to persist across workstation sessions.
  /// Structure is documented below.
  final pulumi.Input<List<WorkstationConfigPersistentDirectory>?>?
  persistentDirectories,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Readiness checks to be performed on a workstation.
  /// Structure is documented below.
  final pulumi.Input<List<WorkstationConfigReadinessCheck>?>? readinessChecks,

  /// Specifies the zones used to replicate the VM and disk resources within the region. If set, exactly two zones within the workstation cluster's region must be specified—for example, `['us-central1-a', 'us-central1-f']`.
  /// If this field is empty, two default zones within the region are used. Immutable after the workstation configuration is created.
  final pulumi.Input<List<String>?>? replicaZones,

  /// How long to wait before automatically stopping a workstation after it was started. A value of 0 indicates that workstations using this configuration should never time out from running duration. Must be greater than 0 and less than 24 hours if `encryptionKey` is set. Defaults to 12 hours.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? runningTimeout,

  /// The ID of the parent workstation cluster.
  required final pulumi.Input<String> workstationClusterId,

  /// The ID to be assigned to the workstation cluster config.
  required final pulumi.Input<String> workstationConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkstationConfigAllowedPort>,
            List<Map<String, dynamic>>
          >(
            allowedPorts,
            (value) =>
                pulumi.Input.encodeList<
                  WorkstationConfigAllowedPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'annotations': ?annotations,
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigContainer,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'disableTcpConnections': ?disableTcpConnections,
      'displayName': ?displayName,
      'enableAuditAgent': ?enableAuditAgent,
      'encryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigEncryptionKey,
            Map<String, dynamic>
          >(encryptionKey, (value) => value.toMap()),
      'ephemeralDirectories':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkstationConfigEphemeralDirectory>,
            List<Map<String, dynamic>>
          >(
            ephemeralDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  WorkstationConfigEphemeralDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'host':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'idleAction': ?idleAction,
      'idleTimeout': ?idleTimeout,
      'labels': ?labels,
      'location': location,
      'maxUsableWorkstations': ?maxUsableWorkstations,
      'persistentDirectories':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkstationConfigPersistentDirectory>,
            List<Map<String, dynamic>>
          >(
            persistentDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  WorkstationConfigPersistentDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'readinessChecks':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkstationConfigReadinessCheck>,
            List<Map<String, dynamic>>
          >(
            readinessChecks,
            (value) =>
                pulumi.Input.encodeList<
                  WorkstationConfigReadinessCheck,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaZones': ?replicaZones,
      'runningTimeout': ?runningTimeout,
      'workstationClusterId': workstationClusterId,
      'workstationConfigId': workstationConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedPorts: pulumi.decodeOptionalInput(
        map['allowedPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkstationConfigAllowedPort.fromMap,
        ),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        WorkstationConfigContainer.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disableTcpConnections: pulumi.decodeOptionalInput(
        map['disableTcpConnections'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableAuditAgent: pulumi.decodeOptionalInput(
        map['enableAuditAgent'],
        pulumi.decodeBool,
      ),
      encryptionKey: pulumi.decodeOptionalObjectInput(
        map['encryptionKey'],
        WorkstationConfigEncryptionKey.fromMap,
      ),
      ephemeralDirectories: pulumi.decodeOptionalInput(
        map['ephemeralDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkstationConfigEphemeralDirectory.fromMap,
        ),
      ),
      host: pulumi.decodeOptionalObjectInput(
        map['host'],
        WorkstationConfigHost.fromMap,
      ),
      idleAction: pulumi.decodeOptionalInput(
        map['idleAction'],
        pulumi.decodeString,
      ),
      idleTimeout: pulumi.decodeOptionalInput(
        map['idleTimeout'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maxUsableWorkstations: pulumi.decodeOptionalInput(
        map['maxUsableWorkstations'],
        pulumi.decodeInt,
      ),
      persistentDirectories: pulumi.decodeOptionalInput(
        map['persistentDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkstationConfigPersistentDirectory.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      readinessChecks: pulumi.decodeOptionalInput(
        map['readinessChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkstationConfigReadinessCheck.fromMap,
        ),
      ),
      replicaZones: pulumi.decodeOptionalInput(
        map['replicaZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      runningTimeout: pulumi.decodeOptionalInput(
        map['runningTimeout'],
        pulumi.decodeString,
      ),
      workstationClusterId: pulumi.decodeInput(
        map['workstationClusterId'],
        pulumi.decodeString,
      ),
      workstationConfigId: pulumi.decodeInput(
        map['workstationConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
