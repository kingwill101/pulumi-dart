// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_or_target.dart';

/// Details about connectivity issue. Applicable when root resource causing the issue is not identified. For example, when a VM is impacted due to a network issue, the impacted resource could be VM or the network. In such cases, the connectivity field will have the details about both VM and network.
class const Connectivity({
  /// Port number for the connection
  final pulumi.Input<int?>? port,

  /// Protocol used for the connection
  final pulumi.Input<dynamic>? protocol,

  /// Source from which the connection was attempted
  final pulumi.Input<SourceOrTarget?>? source,

  /// target which connection was attempted
  final pulumi.Input<SourceOrTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': ?port,
      'protocol': ?protocol,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            SourceOrTarget,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            SourceOrTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        SourceOrTarget.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        SourceOrTarget.fromMap,
      ),
    );
  }
}
