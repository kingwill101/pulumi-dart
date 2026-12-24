// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'desired_configuration_response.dart';
import 'policy_assignment_properties_response.dart';
import 'service_information_response.dart';
import 'sku_response.dart';

/// Properties of the ManagedOps resource.
class const ManagedOpsPropertiesResponse({
  /// Desired configuration input by the user.
  required final pulumi.Input<DesiredConfigurationResponse>
  desiredConfiguration,

  /// Policy assignments created for managing services.
  required final pulumi.Input<PolicyAssignmentPropertiesResponse>
  policyAssignmentProperties,

  /// Provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// Services provisioned by this resource.
  required final pulumi.Input<ServiceInformationResponse> services,

  /// Product plan details of this resource.
  required final pulumi.Input<SkuResponse> sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredConfiguration':
          pulumi.Input.mapInputValue<
            DesiredConfigurationResponse,
            Map<String, dynamic>
          >(desiredConfiguration, (value) => value.toMap()),
      'policyAssignmentProperties':
          pulumi.Input.mapInputValue<
            PolicyAssignmentPropertiesResponse,
            Map<String, dynamic>
          >(policyAssignmentProperties, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'services':
          pulumi.Input.mapInputValue<
            ServiceInformationResponse,
            Map<String, dynamic>
          >(services, (value) => value.toMap()),
      'sku': pulumi.Input.mapInputValue<SkuResponse, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredConfiguration: pulumi.decodeObjectInput(
        map['desiredConfiguration'],
        DesiredConfigurationResponse.fromMap,
      ),
      policyAssignmentProperties: pulumi.decodeObjectInput(
        map['policyAssignmentProperties'],
        PolicyAssignmentPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      services: pulumi.decodeObjectInput(
        map['services'],
        ServiceInformationResponse.fromMap,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], SkuResponse.fromMap),
    );
  }
}
