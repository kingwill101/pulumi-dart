// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTopology({
  /// Sets the number of CPU clusters configured within the domain.
  final pulumi.Input<double?>? clusters,

  /// Configures the number of cores allocated to each CPU within the domain topology.
  final pulumi.Input<double?>? cores,

  /// Specifies the number of dies configured for the CPUs within the domain topology.
  final pulumi.Input<double?>? dies,

  /// Configures the number of CPU sockets defined in the domain's CPU topology.
  final pulumi.Input<double?>? sockets,

  /// Sets the number of threads associated with each core in the CPU topology.
  final pulumi.Input<double?>? threads,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusters': ?clusters,
      'cores': ?cores,
      'dies': ?dies,
      'sockets': ?sockets,
      'threads': ?threads,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusters: pulumi.decodeOptionalInput(
        map['clusters'],
        pulumi.decodeNumber,
      ),
      cores: pulumi.decodeOptionalInput(map['cores'], pulumi.decodeNumber),
      dies: pulumi.decodeOptionalInput(map['dies'], pulumi.decodeNumber),
      sockets: pulumi.decodeOptionalInput(map['sockets'], pulumi.decodeNumber),
      threads: pulumi.decodeOptionalInput(map['threads'], pulumi.decodeNumber),
    );
  }
}
