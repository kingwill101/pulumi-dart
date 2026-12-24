// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InfrastructureConfigurationPlacement({
  /// Availability Zone where your build and test instances will launch.
  final pulumi.Input<String?>? availabilityZone,

  /// ID of the Dedicated Host on which build and test instances run. Conflicts with `hostResourceGroupArn`.
  final pulumi.Input<String?>? hostId,

  /// ARN of the host resource group in which to launch build and test instances. Conflicts with `hostId`.
  final pulumi.Input<String?>? hostResourceGroupArn,

  /// Placement tenancy of the instance. Valid values: `default`, `dedicated` and `host`.
  final pulumi.Input<String?>? tenancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'hostId': ?hostId,
      'hostResourceGroupArn': ?hostResourceGroupArn,
      'tenancy': ?tenancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      hostId: pulumi.decodeOptionalInput(map['hostId'], pulumi.decodeString),
      hostResourceGroupArn: pulumi.decodeOptionalInput(
        map['hostResourceGroupArn'],
        pulumi.decodeString,
      ),
      tenancy: pulumi.decodeOptionalInput(map['tenancy'], pulumi.decodeString),
    );
  }
}
