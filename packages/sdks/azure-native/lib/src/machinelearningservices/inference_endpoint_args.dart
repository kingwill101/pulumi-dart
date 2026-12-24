// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_endpoint.dart';
import 'managed_service_identity.dart';
import 'sku.dart';

/// {@template pulumi_machinelearningservices_inference_endpoint_args_doc}
/// The set of arguments for InferenceEndpoint.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_inference_endpoint_args_doc}
class const InferenceEndpointArgs({
  /// InferenceEndpoint name.
  final pulumi.Input<String?>? endpointName,

  /// Managed service identity (system assigned and/or user assigned identities)
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<InferenceEndpoint> inferenceEndpointProperties,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// InferencePool name.
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Sku details required for ARM contract for Autoscaling.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of Azure Machine Learning workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': ?endpointName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'inferenceEndpointProperties':
          pulumi.Input.mapInputValue<InferenceEndpoint, Map<String, dynamic>>(
            inferenceEndpointProperties,
            (value) => value.toMap(),
          ),
      'kind': ?kind,
      'location': ?location,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      inferenceEndpointProperties: pulumi.decodeObjectInput(
        map['inferenceEndpointProperties'],
        InferenceEndpoint.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
