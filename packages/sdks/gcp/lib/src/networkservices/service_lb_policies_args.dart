// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_lb_policies_auto_capacity_drain.dart';
import 'service_lb_policies_failover_config.dart';
import 'service_lb_policies_isolation_config.dart';

/// {@template pulumi_networkservices_service_lb_policies_service_lb_policies_args_doc}
/// The set of arguments for ServiceLbPolicies.
/// {@endtemplate}
/// {@macro pulumi_networkservices_service_lb_policies_service_lb_policies_args_doc}
class const ServiceLbPoliciesArgs({
  /// Option to specify if an unhealthy MIG/NEG should be considered for global load balancing and traffic routing.
  /// Structure is documented below.
  final pulumi.Input<ServiceLbPoliciesAutoCapacityDrain?>? autoCapacityDrain,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A free-text description of the resource. Max length 1024 characters.
  final pulumi.Input<String?>? description,

  /// Option to specify health based failover behavior. This is not related to Network load balancer FailoverPolicy.
  /// Structure is documented below.
  final pulumi.Input<ServiceLbPoliciesFailoverConfig?>? failoverConfig,

  /// (Optional, Beta)
  /// Configuration to provide isolation support for the associated Backend Service.
  /// Structure is documented below.
  final pulumi.Input<ServiceLbPoliciesIsolationConfig?>? isolationConfig,

  /// Set of label tags associated with the ServiceLbPolicy resource.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The type of load balancing algorithm to be used. The default behavior is WATERFALL_BY_REGION.
  /// Possible values are: `SPRAY_TO_REGION`, `SPRAY_TO_WORLD`, `WATERFALL_BY_REGION`, `WATERFALL_BY_ZONE`.
  final pulumi.Input<String?>? loadBalancingAlgorithm,

  /// The location of the service lb policy.
  required final pulumi.Input<String> location,

  /// Name of the ServiceLbPolicy resource. It matches pattern `projects/{project}/locations/{location}/serviceLbPolicies/{service_lb_policy_name}`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCapacityDrain':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceLbPoliciesAutoCapacityDrain,
            Map<String, dynamic>
          >(autoCapacityDrain, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'failoverConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceLbPoliciesFailoverConfig,
            Map<String, dynamic>
          >(failoverConfig, (value) => value.toMap()),
      'isolationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceLbPoliciesIsolationConfig,
            Map<String, dynamic>
          >(isolationConfig, (value) => value.toMap()),
      'labels': ?labels,
      'loadBalancingAlgorithm': ?loadBalancingAlgorithm,
      'location': location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCapacityDrain: pulumi.decodeOptionalObjectInput(
        map['autoCapacityDrain'],
        ServiceLbPoliciesAutoCapacityDrain.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      failoverConfig: pulumi.decodeOptionalObjectInput(
        map['failoverConfig'],
        ServiceLbPoliciesFailoverConfig.fromMap,
      ),
      isolationConfig: pulumi.decodeOptionalObjectInput(
        map['isolationConfig'],
        ServiceLbPoliciesIsolationConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      loadBalancingAlgorithm: pulumi.decodeOptionalInput(
        map['loadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
