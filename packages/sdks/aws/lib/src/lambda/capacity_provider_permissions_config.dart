// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityProviderPermissionsConfig({
  /// ARN of the IAM role that allows Lambda to manage the Capacity Provider.
  required final pulumi.Input<String> capacityProviderOperatorRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProviderOperatorRoleArn': capacityProviderOperatorRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityProviderOperatorRoleArn: pulumi.decodeInput(
        map['capacityProviderOperatorRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
