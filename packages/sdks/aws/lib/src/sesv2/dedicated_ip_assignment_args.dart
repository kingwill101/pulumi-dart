// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sesv2_dedicated_ip_assignment_dedicated_ip_assignment_args_doc}
/// The set of arguments for DedicatedIpAssignment.
/// {@endtemplate}
/// {@macro pulumi_sesv2_dedicated_ip_assignment_dedicated_ip_assignment_args_doc}
class const DedicatedIpAssignmentArgs({
  /// Dedicated IP address.
  required final pulumi.Input<String> destinationPoolName,

  /// Dedicated IP address.
  required final pulumi.Input<String> ip,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPoolName': destinationPoolName,
      'ip': ip,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPoolName: pulumi.decodeInput(
        map['destinationPoolName'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
