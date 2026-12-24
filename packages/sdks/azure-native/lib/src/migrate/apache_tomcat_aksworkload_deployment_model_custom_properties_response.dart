// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apache_tomcat_aksworkload_deployment_response.dart';

/// ApacheTomcat workload instance model custom properties.
class const ApacheTomcatAKSWorkloadDeploymentModelCustomPropertiesResponse({
  /// ApacheTomcat web application.
  final pulumi.Input<ApacheTomcatAKSWorkloadDeploymentResponse?>?
  apacheTomcatAksWorkloadDeploymentProperties,

  /// Gets or sets the instance type.
  /// Expected value is 'ApacheTomcatAKSWorkloadDeploymentModelCustomProperties'.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apacheTomcatAksWorkloadDeploymentProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ApacheTomcatAKSWorkloadDeploymentResponse,
            Map<String, dynamic>
          >(
            apacheTomcatAksWorkloadDeploymentProperties,
            (value) => value.toMap(),
          ),
      'instanceType': instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apacheTomcatAksWorkloadDeploymentProperties: pulumi
          .decodeOptionalObjectInput(
            map['apacheTomcatAksWorkloadDeploymentProperties'],
            ApacheTomcatAKSWorkloadDeploymentResponse.fromMap,
          ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
