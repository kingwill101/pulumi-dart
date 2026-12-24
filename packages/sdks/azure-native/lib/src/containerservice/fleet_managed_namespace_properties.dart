// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_namespace_properties.dart';
import 'propagation_policy.dart';

/// The properties of a fleet managed namespace.
class const FleetManagedNamespaceProperties({
  /// Action if the managed namespace with the same name already exists. Default is Never.
  required final pulumi.Input<dynamic> adoptionPolicy,

  /// Delete options of a fleet managed namespace. Default is Keep.
  required final pulumi.Input<dynamic> deletePolicy,

  /// The namespace properties for the fleet managed namespace.
  final pulumi.Input<ManagedNamespaceProperties?>? managedNamespaceProperties,

  /// The profile of the propagation to create the namespace.
  final pulumi.Input<PropagationPolicy?>? propagationPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adoptionPolicy': adoptionPolicy,
      'deletePolicy': deletePolicy,
      'managedNamespaceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNamespaceProperties,
            Map<String, dynamic>
          >(managedNamespaceProperties, (value) => value.toMap()),
      'propagationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PropagationPolicy,
            Map<String, dynamic>
          >(propagationPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adoptionPolicy: pulumi.decodeInput(
        map['adoptionPolicy'],
        (value) => value,
      ),
      deletePolicy: pulumi.decodeInput(map['deletePolicy'], (value) => value),
      managedNamespaceProperties: pulumi.decodeOptionalObjectInput(
        map['managedNamespaceProperties'],
        ManagedNamespaceProperties.fromMap,
      ),
      propagationPolicy: pulumi.decodeOptionalObjectInput(
        map['propagationPolicy'],
        PropagationPolicy.fromMap,
      ),
    );
  }
}
