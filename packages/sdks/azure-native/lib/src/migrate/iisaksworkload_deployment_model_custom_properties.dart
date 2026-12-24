// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iisaksworkload_deployment.dart';

/// IIS workload instance model custom properties.
class const IISAKSWorkloadDeploymentModelCustomProperties({
  /// IIS AKS workload deployment.
  final pulumi.Input<IISAKSWorkloadDeployment?>?
  iisAksWorkloadDeploymentProperties,

  /// Gets or sets the instance type.
  /// Expected value is 'IISAKSWorkloadDeploymentModelCustomProperties'.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iisAksWorkloadDeploymentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IISAKSWorkloadDeployment,
            Map<String, dynamic>
          >(iisAksWorkloadDeploymentProperties, (value) => value.toMap()),
      'instanceType': instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iisAksWorkloadDeploymentProperties: pulumi.decodeOptionalObjectInput(
        map['iisAksWorkloadDeploymentProperties'],
        IISAKSWorkloadDeployment.fromMap,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
