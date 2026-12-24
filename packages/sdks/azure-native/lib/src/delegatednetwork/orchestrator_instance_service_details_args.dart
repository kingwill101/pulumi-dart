// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'controller_details.dart';
import 'orchestrator_identity.dart';

/// {@template pulumi_delegatednetwork_orchestrator_instance_service_details_args_doc}
/// The set of arguments for OrchestratorInstanceServiceDetails.
/// {@endtemplate}
/// {@macro pulumi_delegatednetwork_orchestrator_instance_service_details_args_doc}
class const OrchestratorInstanceServiceDetailsArgs({
  /// K8s APIServer url. Either one of apiServerEndpoint or privateLinkResourceId can be specified
  final pulumi.Input<String?>? apiServerEndpoint,

  /// RootCA certificate of kubernetes cluster base64 encoded
  final pulumi.Input<String?>? clusterRootCA,

  /// Properties of the controller.
  required final pulumi.Input<ControllerDetails> controllerDetails,

  /// The identity of the orchestrator
  final pulumi.Input<OrchestratorIdentity?>? identity,

  /// The kind of workbook. Choices are user and shared.
  required final pulumi.Input<dynamic> kind,

  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// AAD ID used with apiserver
  final pulumi.Input<String?>? orchestratorAppId,

  /// TenantID of server App ID
  final pulumi.Input<String?>? orchestratorTenantId,

  /// private link arm resource id. Either one of apiServerEndpoint or privateLinkResourceId can be specified
  final pulumi.Input<String?>? privateLinkResourceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource. It must be a minimum of 3 characters, and a maximum of 63.
  final pulumi.Input<String?>? resourceName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerEndpoint': ?apiServerEndpoint,
      'clusterRootCA': ?clusterRootCA,
      'controllerDetails':
          pulumi.Input.mapInputValue<ControllerDetails, Map<String, dynamic>>(
            controllerDetails,
            (value) => value.toMap(),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            OrchestratorIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': kind,
      'location': ?location,
      'orchestratorAppId': ?orchestratorAppId,
      'orchestratorTenantId': ?orchestratorTenantId,
      'privateLinkResourceId': ?privateLinkResourceId,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerEndpoint: pulumi.decodeOptionalInput(
        map['apiServerEndpoint'],
        pulumi.decodeString,
      ),
      clusterRootCA: pulumi.decodeOptionalInput(
        map['clusterRootCA'],
        pulumi.decodeString,
      ),
      controllerDetails: pulumi.decodeObjectInput(
        map['controllerDetails'],
        ControllerDetails.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        OrchestratorIdentity.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      orchestratorAppId: pulumi.decodeOptionalInput(
        map['orchestratorAppId'],
        pulumi.decodeString,
      ),
      orchestratorTenantId: pulumi.decodeOptionalInput(
        map['orchestratorTenantId'],
        pulumi.decodeString,
      ),
      privateLinkResourceId: pulumi.decodeOptionalInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
