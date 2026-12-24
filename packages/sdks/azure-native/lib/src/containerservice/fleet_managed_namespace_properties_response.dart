// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_managed_namespace_status_response.dart';
import 'managed_namespace_properties_response.dart';
import 'propagation_policy_response.dart';

/// The properties of a fleet managed namespace.
class const FleetManagedNamespacePropertiesResponse({
  /// Action if the managed namespace with the same name already exists. Default is Never.
  required final pulumi.Input<String> adoptionPolicy,

  /// Delete options of a fleet managed namespace. Default is Keep.
  required final pulumi.Input<String> deletePolicy,

  /// The namespace properties for the fleet managed namespace.
  final pulumi.Input<ManagedNamespacePropertiesResponse?>?
  managedNamespaceProperties,

  /// The Azure Portal FQDN of the Fleet hub.
  required final pulumi.Input<String> portalFqdn,

  /// The profile of the propagation to create the namespace.
  final pulumi.Input<PropagationPolicyResponse?>? propagationPolicy,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Status information of the last operation for fleet managed namespace.
  required final pulumi.Input<FleetManagedNamespaceStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adoptionPolicy': adoptionPolicy,
      'deletePolicy': deletePolicy,
      'managedNamespaceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNamespacePropertiesResponse,
            Map<String, dynamic>
          >(managedNamespaceProperties, (value) => value.toMap()),
      'portalFqdn': portalFqdn,
      'propagationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PropagationPolicyResponse,
            Map<String, dynamic>
          >(propagationPolicy, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'status':
          pulumi.Input.mapInputValue<
            FleetManagedNamespaceStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adoptionPolicy: pulumi.decodeInput(
        map['adoptionPolicy'],
        pulumi.decodeString,
      ),
      deletePolicy: pulumi.decodeInput(
        map['deletePolicy'],
        pulumi.decodeString,
      ),
      managedNamespaceProperties: pulumi.decodeOptionalObjectInput(
        map['managedNamespaceProperties'],
        ManagedNamespacePropertiesResponse.fromMap,
      ),
      portalFqdn: pulumi.decodeInput(map['portalFqdn'], pulumi.decodeString),
      propagationPolicy: pulumi.decodeOptionalObjectInput(
        map['propagationPolicy'],
        PropagationPolicyResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        FleetManagedNamespaceStatusResponse.fromMap,
      ),
    );
  }
}
