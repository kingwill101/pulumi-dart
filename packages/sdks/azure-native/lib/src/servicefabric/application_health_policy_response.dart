// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_type_health_policy_response.dart';

/// Defines a health policy used to evaluate the health of an application or one of its children entities.
class const ApplicationHealthPolicyResponse({
  /// Indicates whether warnings are treated with the same severity as errors.
  required final pulumi.Input<bool> considerWarningAsError,

  /// The health policy used by default to evaluate the health of a service type.
  final pulumi.Input<ServiceTypeHealthPolicyResponse?>?
  defaultServiceTypeHealthPolicy,

  /// The maximum allowed percentage of unhealthy deployed applications. Allowed values are Byte values from zero to 100.
  /// The percentage represents the maximum tolerated percentage of deployed applications that can be unhealthy before the application is considered in error.
  /// This is calculated by dividing the number of unhealthy deployed applications over the number of nodes where the application is currently deployed on in the cluster.
  /// The computation rounds up to tolerate one failure on small numbers of nodes. Default percentage is zero.
  required final pulumi.Input<int> maxPercentUnhealthyDeployedApplications,

  /// The map with service type health policy per service type name. The map is empty by default.
  final pulumi.Input<Map<String, ServiceTypeHealthPolicyResponse>?>?
  serviceTypeHealthPolicyMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'considerWarningAsError': considerWarningAsError,
      'defaultServiceTypeHealthPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTypeHealthPolicyResponse,
            Map<String, dynamic>
          >(defaultServiceTypeHealthPolicy, (value) => value.toMap()),
      'maxPercentUnhealthyDeployedApplications':
          maxPercentUnhealthyDeployedApplications,
      'serviceTypeHealthPolicyMap':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ServiceTypeHealthPolicyResponse>,
            Map<String, Map<String, dynamic>>
          >(
            serviceTypeHealthPolicyMap,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ServiceTypeHealthPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      considerWarningAsError: pulumi.decodeInput(
        map['considerWarningAsError'],
        pulumi.decodeBool,
      ),
      defaultServiceTypeHealthPolicy: pulumi.decodeOptionalObjectInput(
        map['defaultServiceTypeHealthPolicy'],
        ServiceTypeHealthPolicyResponse.fromMap,
      ),
      maxPercentUnhealthyDeployedApplications: pulumi.decodeInput(
        map['maxPercentUnhealthyDeployedApplications'],
        pulumi.decodeInt,
      ),
      serviceTypeHealthPolicyMap: pulumi.decodeOptionalInput(
        map['serviceTypeHealthPolicyMap'],
        (value) => pulumi.decodeObjectMap(
          value,
          ServiceTypeHealthPolicyResponse.fromMap,
        ),
      ),
    );
  }
}
