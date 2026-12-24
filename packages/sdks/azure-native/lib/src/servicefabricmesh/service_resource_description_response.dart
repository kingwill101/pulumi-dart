// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_scaling_policy_response.dart';
import 'container_code_package_properties_response.dart';
import 'diagnostics_ref_response.dart';
import 'network_ref_response.dart';

/// This type describes a service resource.
class const ServiceResourceDescriptionResponse({
  /// Auto scaling policies
  final pulumi.Input<List<AutoScalingPolicyResponse>?>? autoScalingPolicies,

  /// Describes the set of code packages that forms the service. A code package describes the container and the properties for running it. All the code packages are started together on the same host and share the same context (network, process etc.).
  required final pulumi.Input<List<ContainerCodePackagePropertiesResponse>>
  codePackages,

  /// User readable description of the service.
  final pulumi.Input<String?>? description,

  /// Reference to sinks in DiagnosticsDescription.
  final pulumi.Input<DiagnosticsRefResponse?>? diagnostics,

  /// Describes the health state of an application resource.
  required final pulumi.Input<String> healthState,

  /// Fully qualified identifier for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// The name of the resource
  final pulumi.Input<String?>? name,

  /// The names of the private networks that this service needs to be part of.
  final pulumi.Input<List<NetworkRefResponse>?>? networkRefs,

  /// The operation system required by the code in service.
  required final pulumi.Input<String> osType,

  /// State of the resource.
  required final pulumi.Input<String> provisioningState,

  /// The number of replicas of the service to create. Defaults to 1 if not specified.
  final pulumi.Input<int?>? replicaCount,

  /// Status of the service.
  required final pulumi.Input<String> status,

  /// Gives additional information about the current status of the service.
  required final pulumi.Input<String> statusDetails,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  required final pulumi.Input<String> type,

  /// When the service's health state is not 'Ok', this additional details from service fabric Health Manager for the user to know why the service is marked unhealthy.
  required final pulumi.Input<String> unhealthyEvaluation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutoScalingPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            autoScalingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  AutoScalingPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'codePackages':
          pulumi.Input.mapInputValue<
            List<ContainerCodePackagePropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            codePackages,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerCodePackagePropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'diagnostics':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticsRefResponse,
            Map<String, dynamic>
          >(diagnostics, (value) => value.toMap()),
      'healthState': healthState,
      'id': id,
      'name': ?name,
      'networkRefs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkRefResponse>,
            List<Map<String, dynamic>>
          >(
            networkRefs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkRefResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osType': osType,
      'provisioningState': provisioningState,
      'replicaCount': ?replicaCount,
      'status': status,
      'statusDetails': statusDetails,
      'type': type,
      'unhealthyEvaluation': unhealthyEvaluation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingPolicies: pulumi.decodeOptionalInput(
        map['autoScalingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, AutoScalingPolicyResponse.fromMap),
      ),
      codePackages: pulumi.decodeInput(
        map['codePackages'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerCodePackagePropertiesResponse.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diagnostics: pulumi.decodeOptionalObjectInput(
        map['diagnostics'],
        DiagnosticsRefResponse.fromMap,
      ),
      healthState: pulumi.decodeInput(map['healthState'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkRefs: pulumi.decodeOptionalInput(
        map['networkRefs'],
        (value) => pulumi.decodeObjectList(value, NetworkRefResponse.fromMap),
      ),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusDetails: pulumi.decodeInput(
        map['statusDetails'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unhealthyEvaluation: pulumi.decodeInput(
        map['unhealthyEvaluation'],
        pulumi.decodeString,
      ),
    );
  }
}
