// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_response_workstations_v1beta.dart';
import 'customer_encryption_key_response_workstations_v1beta.dart';
import 'ephemeral_directory_response.dart';
import 'host_response_workstations_v1beta.dart';
import 'persistent_directory_response_workstations_v1beta.dart';
import 'readiness_check_response_workstations_v1beta.dart';
import 'status_response_workstations_v1beta.dart';

/// Result data returned by getWorkstationConfig.
class const GetWorkstationConfigWorkstationsV1betaResult({
  /// Optional. Client-specified annotations.
  final Map<String, String>? annotations,

  /// Status conditions describing the current resource state.
  final List<StatusResponseWorkstationsV1beta>? conditions,

  /// Optional. Container that runs upon startup for each workstation using this workstation configuration.
  final ContainerResponseWorkstationsV1beta? container,

  /// Time when this workstation configuration was created.
  final String? createTime,

  /// Whether this resource is degraded, in which case it may require user action to restore full functionality. See also the conditions field.
  final bool? degraded,

  /// Time when this workstation configuration was soft-deleted.
  final String? deleteTime,

  /// Optional. Disables support for plain TCP connections in the workstation. By default the service supports TCP connections via a websocket relay. Setting this option to true disables that relay, which prevents the usage of services that require plain tcp connections, such as ssh. When enabled, all communication must occur over https or wss.
  final bool? disableTcpConnections,

  /// Optional. Human-readable name for this workstation configuration.
  final String? displayName,

  /// Optional. Whether to enable Linux `auditd` logging on the workstation. When enabled, a service account must also be specified that has `logging.buckets.write` permission on the project. Operating system audit logging is distinct from [Cloud Audit Logs](https://cloud.google.com/workstations/docs/audit-logging).
  final bool? enableAuditAgent,

  /// Immutable. Encrypts resources of this workstation configuration using a customer-managed encryption key (CMEK). If specified, the boot disk of the Compute Engine instance and the persistent disk are encrypted using this encryption key. If this field is not set, the disks are encrypted using a generated key. Customer-managed encryption keys do not protect disk metadata. If the customer-managed encryption key is rotated, when the workstation instance is stopped, the system attempts to recreate the persistent disk with the new version of the key. Be sure to keep older versions of the key until the persistent disk is recreated. Otherwise, data on the persistent disk might be lost. If the encryption key is revoked, the workstation session automatically stops within 7 hours. Immutable after the workstation configuration is created.
  final CustomerEncryptionKeyResponseWorkstationsV1beta? encryptionKey,

  /// Optional. Ephemeral directories which won't persist across workstation sessions.
  final List<EphemeralDirectoryResponse>? ephemeralDirectories,

  /// Optional. Checksum computed by the server. May be sent on update and delete requests to make sure that the client has an up-to-date value before proceeding.
  final String? etag,

  /// Optional. Runtime host for the workstation.
  final HostResponseWorkstationsV1beta? host,

  /// Optional. Number of seconds to wait before automatically stopping a workstation after it last received user traffic. A value of `"0s"` indicates that Cloud Workstations VMs created with this configuration should never time out due to idleness. Provide [duration](https://developers.google.com/protocol-buffers/docs/reference/google.protobuf#duration) terminated by `s` for seconds—for example, `"7200s"` (2 hours). The default is `"1200s"` (20 minutes).
  final String? idleTimeout,

  /// Optional. [Labels](https://cloud.google.com/workstations/docs/label-resources) that are applied to the workstation configuration and that are also propagated to the underlying Compute Engine resources.
  final Map<String, String>? labels,

  /// Identifier. Full name of this workstation configuration.
  final String? name,

  /// Optional. Directories to persist across workstation sessions.
  final List<PersistentDirectoryResponseWorkstationsV1beta>?
  persistentDirectories,

  /// Optional. Readiness checks to perform when starting a workstation using this workstation configuration. Mark a workstation as running only after all specified readiness checks return 200 status codes.
  final List<ReadinessCheckResponseWorkstationsV1beta>? readinessChecks,

  /// Indicates whether this workstation configuration is currently being updated to match its intended state.
  final bool? reconciling,

  /// Optional. Immutable. Specifies the zones used to replicate the VM and disk resources within the region. If set, exactly two zones within the workstation cluster's region must be specified—for example, `['us-central1-a', 'us-central1-f']`. If this field is empty, two default zones within the region are used. Immutable after the workstation configuration is created.
  final List<String>? replicaZones,

  /// Optional. Number of seconds that a workstation can run until it is automatically shut down. We recommend that workstations be shut down daily to reduce costs and so that security updates can be applied upon restart. The idle_timeout and running_timeout fields are independent of each other. Note that the running_timeout field shuts down VMs after the specified time, regardless of whether or not the VMs are idle. Provide duration terminated by `s` for seconds—for example, `"54000s"` (15 hours). Defaults to `"43200s"` (12 hours). A value of `"0s"` indicates that workstations using this configuration should never time out. If encryption_key is set, it must be greater than `"0s"` and less than `"86400s"` (24 hours). Warning: A value of `"0s"` indicates that Cloud Workstations VMs created with this configuration have no maximum running time. This is strongly discouraged because you incur costs and will not pick up security updates.
  final String? runningTimeout,

  /// A system-assigned unique identifier for this workstation configuration.
  final String? uid,

  /// Time when this workstation configuration was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StatusResponseWorkstationsV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'container': ?container?.toMap(),
      'createTime': ?createTime,
      'degraded': ?degraded,
      'deleteTime': ?deleteTime,
      'disableTcpConnections': ?disableTcpConnections,
      'displayName': ?displayName,
      'enableAuditAgent': ?enableAuditAgent,
      'encryptionKey': ?encryptionKey?.toMap(),
      'ephemeralDirectories': ?switch (ephemeralDirectories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EphemeralDirectoryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'host': ?host?.toMap(),
      'idleTimeout': ?idleTimeout,
      'labels': ?labels,
      'name': ?name,
      'persistentDirectories': ?switch (persistentDirectories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PersistentDirectoryResponseWorkstationsV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'readinessChecks': ?switch (readinessChecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ReadinessCheckResponseWorkstationsV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'reconciling': ?reconciling,
      'replicaZones': ?replicaZones,
      'runningTimeout': ?runningTimeout,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusResponseWorkstationsV1beta.fromMap,
        ),
      ),
      container: pulumi.decodeNullableObject(
        map['container'],
        ContainerResponseWorkstationsV1beta.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      degraded: pulumi.decodeOptional(map['degraded'], pulumi.decodeBool),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      disableTcpConnections: pulumi.decodeOptional(
        map['disableTcpConnections'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableAuditAgent: pulumi.decodeOptional(
        map['enableAuditAgent'],
        pulumi.decodeBool,
      ),
      encryptionKey: pulumi.decodeNullableObject(
        map['encryptionKey'],
        CustomerEncryptionKeyResponseWorkstationsV1beta.fromMap,
      ),
      ephemeralDirectories: pulumi.decodeOptional(
        map['ephemeralDirectories'],
        (value) =>
            pulumi.decodeObjectList(value, EphemeralDirectoryResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      host: pulumi.decodeNullableObject(
        map['host'],
        HostResponseWorkstationsV1beta.fromMap,
      ),
      idleTimeout: pulumi.decodeOptional(
        map['idleTimeout'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      persistentDirectories: pulumi.decodeOptional(
        map['persistentDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          PersistentDirectoryResponseWorkstationsV1beta.fromMap,
        ),
      ),
      readinessChecks: pulumi.decodeOptional(
        map['readinessChecks'],
        (value) => pulumi.decodeObjectList(
          value,
          ReadinessCheckResponseWorkstationsV1beta.fromMap,
        ),
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      replicaZones: pulumi.decodeOptional(
        map['replicaZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      runningTimeout: pulumi.decodeOptional(
        map['runningTimeout'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
