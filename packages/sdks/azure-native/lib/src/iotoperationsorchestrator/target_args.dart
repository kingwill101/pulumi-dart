// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'component_properties.dart';
import 'extended_location.dart';
import 'reconciliation_policy.dart';
import 'topologies_properties.dart';

/// {@template pulumi_iotoperationsorchestrator_target_args_doc}
/// The set of arguments for Target.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsorchestrator_target_args_doc}
class const TargetArgs({
  /// A list of components.
  final pulumi.Input<List<ComponentProperties>?>? components,

  /// Edge location of the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of target.
  final pulumi.Input<String?>? name,

  /// Reconciliation Policy.
  final pulumi.Input<ReconciliationPolicy?>? reconciliationPolicy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Deployment scope (such as Kubernetes namespace).
  final pulumi.Input<String?>? scope,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Defines the device topology for a target or instance.
  final pulumi.Input<List<TopologiesProperties>?>? topologies,

  /// Version of the particular resource.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComponentProperties>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  ComponentProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'tags': ?tags,
      'topologies':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopologiesProperties>,
            List<Map<String, dynamic>>
          >(
            topologies,
            (value) =>
                pulumi.Input.encodeList<
                  TopologiesProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) => pulumi.decodeObjectList(value, ComponentProperties.fromMap),
      ),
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topologies: pulumi.decodeOptionalInput(
        map['topologies'],
        (value) => pulumi.decodeObjectList(value, TopologiesProperties.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
