// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadIdentityServiceAgentServiceAgent({
  /// (Output)
  final pulumi.Input<String?>? container,

  /// (Output)
  final pulumi.Input<String?>? name,

  /// (Output)
  final pulumi.Input<String?>? principal,

  /// (Output)
  final pulumi.Input<String?>? role,

  /// (Output)
  final pulumi.Input<String?>? serviceProducer,

  /// (Output)
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': ?container,
      'name': ?name,
      'principal': ?principal,
      'role': ?role,
      'serviceProducer': ?serviceProducer,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalInput(
        map['container'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principal: pulumi.decodeOptionalInput(
        map['principal'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      serviceProducer: pulumi.decodeOptionalInput(
        map['serviceProducer'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
