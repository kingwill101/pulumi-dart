// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the SAP Enqueue Replication Server (ERS) properties.
class const EnqueueReplicationServerPropertiesResponse({
  /// Defines the type of Enqueue Replication Server.
  required final pulumi.Input<String> ersVersion,

  /// Defines the health of SAP Instances.
  required final pulumi.Input<String> health,

  /// ERS SAP Hostname.
  required final pulumi.Input<String> hostname,

  /// ERS Instance Number.
  required final pulumi.Input<String> instanceNo,

  /// ERS SAP IP Address.
  required final pulumi.Input<String> ipAddress,

  /// ERS SAP Kernel Patch level.
  required final pulumi.Input<String> kernelPatch,

  /// ERS SAP Kernel Version.
  required final pulumi.Input<String> kernelVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ersVersion': ersVersion,
      'health': health,
      'hostname': hostname,
      'instanceNo': instanceNo,
      'ipAddress': ipAddress,
      'kernelPatch': kernelPatch,
      'kernelVersion': kernelVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ersVersion: pulumi.decodeInput(map['ersVersion'], pulumi.decodeString),
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      instanceNo: pulumi.decodeInput(map['instanceNo'], pulumi.decodeString),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      kernelPatch: pulumi.decodeInput(map['kernelPatch'], pulumi.decodeString),
      kernelVersion: pulumi.decodeInput(
        map['kernelVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
