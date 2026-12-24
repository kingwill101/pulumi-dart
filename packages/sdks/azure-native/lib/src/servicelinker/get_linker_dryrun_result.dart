import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_error_dryrun_prerequisite_result_response.dart';
import 'create_or_update_dryrun_parameters_response.dart';
import 'dryrun_operation_preview_response.dart';
import 'permissions_missing_dryrun_prerequisite_result_response.dart';
import 'system_data_response.dart';

/// Result data returned by getLinkerDryrun.
class const GetLinkerDryrunResult({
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
  /// Typed view of [prerequisiteResults].
  List<GetLinkerDryrunResultPrerequisiteResultsUnion>?
  get prerequisiteResultsValue => pulumi
      .decodeOptional<List<GetLinkerDryrunResultPrerequisiteResultsUnion>>(
        prerequisiteResults,
        (items) =>
            pulumi.decodeList<GetLinkerDryrunResultPrerequisiteResultsUnion>(
              items,
              GetLinkerDryrunResultPrerequisiteResultsUnion.fromValue,
            ),
      );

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

/// Typed variants selected by the 'type' wire property.
sealed class GetLinkerDryrunResultPrerequisiteResultsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetLinkerDryrunResultPrerequisiteResultsUnion item => item,
    BasicErrorDryrunPrerequisiteResultResponse item =>
      GetLinkerDryrunResultPrerequisiteResultsUnionAsBasicErrorDryrunPrerequisiteResultResponse(
        item,
      ),
    PermissionsMissingDryrunPrerequisiteResultResponse item =>
      GetLinkerDryrunResultPrerequisiteResultsUnionAsPermissionsMissingDryrunPrerequisiteResultResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetLinkerDryrunResultPrerequisiteResultsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetLinkerDryrunResultPrerequisiteResultsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'basicError' =>
      GetLinkerDryrunResultPrerequisiteResultsUnionAsBasicErrorDryrunPrerequisiteResultResponse(
        BasicErrorDryrunPrerequisiteResultResponse.fromMap(map),
      ),
    'permissionsMissing' =>
      GetLinkerDryrunResultPrerequisiteResultsUnionAsPermissionsMissingDryrunPrerequisiteResultResponse(
        PermissionsMissingDryrunPrerequisiteResultResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetLinkerDryrunResultPrerequisiteResultsUnion discriminator',
    ),
  };
}

final class const GetLinkerDryrunResultPrerequisiteResultsUnionAsBasicErrorDryrunPrerequisiteResultResponse(
  final BasicErrorDryrunPrerequisiteResultResponse value,
) extends GetLinkerDryrunResultPrerequisiteResultsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'basicError', ...value.toMap()};
}

final class const GetLinkerDryrunResultPrerequisiteResultsUnionAsPermissionsMissingDryrunPrerequisiteResultResponse(
  final PermissionsMissingDryrunPrerequisiteResultResponse value,
) extends GetLinkerDryrunResultPrerequisiteResultsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'permissionsMissing',
    ...value.toMap(),
  };
}
