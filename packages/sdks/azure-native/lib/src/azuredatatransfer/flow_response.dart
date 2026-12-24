// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_propertieslist_list_flows_by_pipeline_response.dart';
import 'managed_service_identity_response.dart';
import 'plan_response.dart';
import 'system_data_response.dart';

/// The flow resource definition.
class const FlowResponse({
  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,

  /// The geo-location where the resource lives
  required final pulumi.Input<String> location,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// Details of the resource plan.
  final pulumi.Input<PlanResponse?>? plan,

  /// Properties of flow
  final pulumi.Input<FlowPropertieslistListFlowsByPipelineResponse?>?
  properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': location,
      'name': name,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            PlanResponse,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            FlowPropertieslistListFlowsByPipelineResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], PlanResponse.fromMap),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        FlowPropertieslistListFlowsByPipelineResponse.fromMap,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
