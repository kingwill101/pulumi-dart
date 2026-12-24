// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_compute_properties_response.dart';
import 'integration_runtime_customer_virtual_network_response.dart';
import 'integration_runtime_ssis_properties_response.dart';

/// Managed integration runtime, including managed elastic and managed dedicated integration runtimes.
class const ManagedIntegrationRuntimeResponse({
  /// The compute resource for managed integration runtime.
  final pulumi.Input<IntegrationRuntimeComputePropertiesResponse?>?
  computeProperties,

  /// The name of virtual network to which Azure-SSIS integration runtime will join
  final pulumi.Input<IntegrationRuntimeCustomerVirtualNetworkResponse?>?
  customerVirtualNetwork,

  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// The id of the managed virtual network.
  final pulumi.Input<String?>? id,

  /// Integration runtime state, only valid for managed dedicated integration runtime.
  required final pulumi.Input<String> provisioningState,

  /// The reference name of the managed virtual network
  final pulumi.Input<String?>? referenceName,

  /// SSIS properties for managed integration runtime.
  final pulumi.Input<IntegrationRuntimeSsisPropertiesResponse?>? ssisProperties,

  /// The type of integration runtime.
  /// Expected value is 'Managed'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeComputePropertiesResponse,
            Map<String, dynamic>
          >(computeProperties, (value) => value.toMap()),
      'customerVirtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeCustomerVirtualNetworkResponse,
            Map<String, dynamic>
          >(customerVirtualNetwork, (value) => value.toMap()),
      'description': ?description,
      'id': ?id,
      'provisioningState': provisioningState,
      'referenceName': ?referenceName,
      'ssisProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisPropertiesResponse,
            Map<String, dynamic>
          >(ssisProperties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeProperties: pulumi.decodeOptionalObjectInput(
        map['computeProperties'],
        IntegrationRuntimeComputePropertiesResponse.fromMap,
      ),
      customerVirtualNetwork: pulumi.decodeOptionalObjectInput(
        map['customerVirtualNetwork'],
        IntegrationRuntimeCustomerVirtualNetworkResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      referenceName: pulumi.decodeOptionalInput(
        map['referenceName'],
        pulumi.decodeString,
      ),
      ssisProperties: pulumi.decodeOptionalObjectInput(
        map['ssisProperties'],
        IntegrationRuntimeSsisPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
