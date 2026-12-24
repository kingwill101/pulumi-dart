// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_access_config.dart';
import 'runtime_software_config.dart';
import 'virtual_machine.dart';

/// {@template pulumi_notebooks_v1_runtime_args_doc}
/// The set of arguments for Runtime.
/// {@endtemplate}
/// {@macro pulumi_notebooks_v1_runtime_args_doc}
class const RuntimeArgs({
  /// The config settings for accessing runtime.
  final pulumi.Input<RuntimeAccessConfig?>? accessConfig,

  /// Optional. The labels to associate with this Managed Notebook or Runtime. Label **keys** must contain 1 to 63 characters, and must conform to [RFC 1035](https://www.ietf.org/rfc/rfc1035.txt). Label **values** may be empty, but, if present, must contain 1 to 63 characters, and must conform to [RFC 1035](https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a cluster.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Idempotent request UUID.
  final pulumi.Input<String?>? requestId,

  /// Required. User-defined unique ID of this Runtime.
  required final pulumi.Input<String> runtimeId,

  /// The config settings for software inside the runtime.
  final pulumi.Input<RuntimeSoftwareConfig?>? softwareConfig,

  /// Use a Compute Engine VM image to start the managed notebook instance.
  final pulumi.Input<VirtualMachine?>? virtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeAccessConfig,
            Map<String, dynamic>
          >(accessConfig, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'requestId': ?requestId,
      'runtimeId': runtimeId,
      'softwareConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeSoftwareConfig,
            Map<String, dynamic>
          >(softwareConfig, (value) => value.toMap()),
      'virtualMachine':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachine,
            Map<String, dynamic>
          >(virtualMachine, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfig: pulumi.decodeOptionalObjectInput(
        map['accessConfig'],
        RuntimeAccessConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      runtimeId: pulumi.decodeInput(map['runtimeId'], pulumi.decodeString),
      softwareConfig: pulumi.decodeOptionalObjectInput(
        map['softwareConfig'],
        RuntimeSoftwareConfig.fromMap,
      ),
      virtualMachine: pulumi.decodeOptionalObjectInput(
        map['virtualMachine'],
        VirtualMachine.fromMap,
      ),
    );
  }
}
