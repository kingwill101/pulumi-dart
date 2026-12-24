// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInfrastructureConfigurationPlacement({
  /// Availability Zone where your build and test instances will launch.
  required final pulumi.Input<String> availabilityZone,

  /// ID of the Dedicated Host on which build and test instances run.
  required final pulumi.Input<String> hostId,

  /// ARN of the host resource group in which to launch build and test instances.
  required final pulumi.Input<String> hostResourceGroupArn,

  /// Placement tenancy of the instance.
  required final pulumi.Input<String> tenancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': availabilityZone,
      'hostId': hostId,
      'hostResourceGroupArn': hostResourceGroupArn,
      'tenancy': tenancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      hostId: pulumi.decodeInput(map['hostId'], pulumi.decodeString),
      hostResourceGroupArn: pulumi.decodeInput(
        map['hostResourceGroupArn'],
        pulumi.decodeString,
      ),
      tenancy: pulumi.decodeInput(map['tenancy'], pulumi.decodeString),
    );
  }
}
