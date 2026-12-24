// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'reconciliation_policy.dart';
import 'target_selector_properties.dart';

/// {@template pulumi_iotoperationsorchestrator_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsorchestrator_instance_args_doc}
class const InstanceArgs({
  /// Edge location of the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of Instance.
  final pulumi.Input<String?>? name,

  /// Reconciliation Policy.
  final pulumi.Input<ReconciliationPolicy?>? reconciliationPolicy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Deployment scope (such as Kubernetes namespace).
  final pulumi.Input<String?>? scope,

  /// Name of the solution.
  final pulumi.Input<String?>? solution,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Defines the Target the Instance will deploy to.
  final pulumi.Input<TargetSelectorProperties?>? target,

  /// Version of the particular resource.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'name': ?name,
      'reconciliationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ReconciliationPolicy,
            Map<String, dynamic>
          >(reconciliationPolicy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'solution': ?solution,
      'tags': ?tags,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            TargetSelectorProperties,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      reconciliationPolicy: pulumi.decodeOptionalObjectInput(
        map['reconciliationPolicy'],
        ReconciliationPolicy.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      solution: pulumi.decodeOptionalInput(
        map['solution'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        TargetSelectorProperties.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
