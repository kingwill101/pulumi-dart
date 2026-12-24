// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties that determine the run agent configuration.
class const AgentPropertiesResponse({
  /// The CPU configuration in terms of number of cores required for the run.
  final pulumi.Input<int?>? cpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeInt));
  }
}
