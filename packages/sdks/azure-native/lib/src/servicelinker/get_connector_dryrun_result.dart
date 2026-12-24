// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_or_update_dryrun_parameters_response.dart';
import 'dryrun_operation_preview_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnectorDryrun.
class const GetConnectorDryrunResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// the preview of the operations for creation
  final List<DryrunOperationPreviewResponse>? operationPreviews,

  /// The parameters of the dryrun
  final CreateOrUpdateDryrunParametersResponse? parameters,

  /// the result of the dryrun
  final List<dynamic>? prerequisiteResults,

  /// The provisioning state.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'operationPreviews': ?switch (operationPreviews) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DryrunOperationPreviewResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'parameters': ?parameters?.toMap(),
      'prerequisiteResults': ?prerequisiteResults,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operationPreviews: pulumi.decodeOptional(
        map['operationPreviews'],
        (value) => pulumi.decodeObjectList(
          value,
          DryrunOperationPreviewResponse.fromMap,
        ),
      ),
      parameters: pulumi.decodeNullableObject(
        map['parameters'],
        CreateOrUpdateDryrunParametersResponse.fromMap,
      ),
      prerequisiteResults: pulumi.decodeOptional(
        map['prerequisiteResults'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
