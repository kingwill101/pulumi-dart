// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DedicatedIpAssignment resources.
class const DedicatedIpAssignmentState({
  /// Dedicated IP address.
  final pulumi.Input<String?>? destinationPoolName,

  /// Dedicated IP address.
  final pulumi.Input<String?>? ip,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPoolName': ?destinationPoolName,
      'ip': ?ip,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPoolName: pulumi.decodeOptionalInput(
        map['destinationPoolName'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
