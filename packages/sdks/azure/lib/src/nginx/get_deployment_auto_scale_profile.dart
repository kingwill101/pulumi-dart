// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDeploymentAutoScaleProfile({
  /// The maximum number of NGINX capacity units for this NGINX Deployment.
  required final pulumi.Input<int> maxCapacity,

  /// The minimum number of NGINX capacity units for this NGINX Deployment.
  required final pulumi.Input<int> minCapacity,

  /// The name of this NGINX Deployment.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCapacity': maxCapacity,
      'minCapacity': minCapacity,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCapacity: pulumi.decodeInput(map['maxCapacity'], pulumi.decodeInt),
      minCapacity: pulumi.decodeInput(map['minCapacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
