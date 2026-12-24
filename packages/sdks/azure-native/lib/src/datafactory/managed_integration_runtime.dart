// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_compute_properties.dart';
import 'integration_runtime_customer_virtual_network.dart';
import 'integration_runtime_ssis_properties.dart';
import 'managed_virtual_network_reference.dart';

/// Managed integration runtime, including managed elastic and managed dedicated integration runtimes.
class const ManagedIntegrationRuntime({
  /// The compute resource for managed integration runtime.
  final pulumi.Input<IntegrationRuntimeComputeProperties?>? computeProperties,

  /// The name of virtual network to which Azure-SSIS integration runtime will join
  final pulumi.Input<IntegrationRuntimeCustomerVirtualNetwork?>?
  customerVirtualNetwork,

  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// Managed Virtual Network reference.
  final pulumi.Input<ManagedVirtualNetworkReference?>? managedVirtualNetwork,

  /// SSIS properties for managed integration runtime.
  final pulumi.Input<IntegrationRuntimeSsisProperties?>? ssisProperties,

  /// The type of integration runtime.
  /// Expected value is 'Managed'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeComputeProperties,
            Map<String, dynamic>
          >(computeProperties, (value) => value.toMap()),
      'customerVirtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeCustomerVirtualNetwork,
            Map<String, dynamic>
          >(customerVirtualNetwork, (value) => value.toMap()),
      'description': ?description,
      'managedVirtualNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedVirtualNetworkReference,
            Map<String, dynamic>
          >(managedVirtualNetwork, (value) => value.toMap()),
      'ssisProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisProperties,
            Map<String, dynamic>
          >(ssisProperties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeProperties: pulumi.decodeOptionalObjectInput(
        map['computeProperties'],
        IntegrationRuntimeComputeProperties.fromMap,
      ),
      customerVirtualNetwork: pulumi.decodeOptionalObjectInput(
        map['customerVirtualNetwork'],
        IntegrationRuntimeCustomerVirtualNetwork.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      managedVirtualNetwork: pulumi.decodeOptionalObjectInput(
        map['managedVirtualNetwork'],
        ManagedVirtualNetworkReference.fromMap,
      ),
      ssisProperties: pulumi.decodeOptionalObjectInput(
        map['ssisProperties'],
        IntegrationRuntimeSsisProperties.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
