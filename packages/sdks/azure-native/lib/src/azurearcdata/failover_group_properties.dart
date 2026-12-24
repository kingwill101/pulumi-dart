// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'failover_group_spec.dart';

/// The properties of a failover group resource.
class const FailoverGroupProperties({
  /// The resource ID of the partner SQL managed instance.
  required final pulumi.Input<String> partnerManagedInstanceId,

  /// The specifications of the failover group resource.
  required final pulumi.Input<FailoverGroupSpec> spec,

  /// The status of the failover group custom resource.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partnerManagedInstanceId': partnerManagedInstanceId,
      'spec':
          pulumi.Input.mapInputValue<FailoverGroupSpec, Map<String, dynamic>>(
            spec,
            (value) => value.toMap(),
          ),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerManagedInstanceId: pulumi.decodeInput(
        map['partnerManagedInstanceId'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeObjectInput(map['spec'], FailoverGroupSpec.fromMap),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
