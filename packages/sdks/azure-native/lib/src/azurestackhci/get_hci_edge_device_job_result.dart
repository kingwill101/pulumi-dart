import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_collect_log_job_properties_response.dart';
import 'hci_remote_support_job_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getHciEdgeDeviceJob.
class const GetHciEdgeDeviceJobResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Edge device kind.
  /// Expected value is 'HCI'.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// HCI Edge device job properties
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetHciEdgeDeviceJobResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetHciEdgeDeviceJobResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'properties': ?properties,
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
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'jobType' wire property.
sealed class GetHciEdgeDeviceJobResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetHciEdgeDeviceJobResultPropertiesUnion item => item,
    HciCollectLogJobPropertiesResponse item =>
      GetHciEdgeDeviceJobResultPropertiesUnionAsHciCollectLogJobPropertiesResponse(
        item,
      ),
    HciRemoteSupportJobPropertiesResponse item =>
      GetHciEdgeDeviceJobResultPropertiesUnionAsHciRemoteSupportJobPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetHciEdgeDeviceJobResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetHciEdgeDeviceJobResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'CollectLog' =>
      GetHciEdgeDeviceJobResultPropertiesUnionAsHciCollectLogJobPropertiesResponse(
        HciCollectLogJobPropertiesResponse.fromMap(map),
      ),
    'RemoteSupport' =>
      GetHciEdgeDeviceJobResultPropertiesUnionAsHciRemoteSupportJobPropertiesResponse(
        HciRemoteSupportJobPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetHciEdgeDeviceJobResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetHciEdgeDeviceJobResultPropertiesUnionAsHciCollectLogJobPropertiesResponse(
  final HciCollectLogJobPropertiesResponse value,
) extends GetHciEdgeDeviceJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'CollectLog', ...value.toMap()};
}

final class const GetHciEdgeDeviceJobResultPropertiesUnionAsHciRemoteSupportJobPropertiesResponse(
  final HciRemoteSupportJobPropertiesResponse value,
) extends GetHciEdgeDeviceJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobType': 'RemoteSupport',
    ...value.toMap(),
  };
}
