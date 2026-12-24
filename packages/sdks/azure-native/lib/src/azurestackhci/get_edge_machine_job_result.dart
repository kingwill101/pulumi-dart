import 'package:pulumi/pulumi.dart' as pulumi;

import 'download_os_job_properties_response.dart';
import 'edge_machine_collect_log_job_properties_response.dart';
import 'edge_machine_remote_support_job_properties_response.dart';
import 'provision_os_job_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getEdgeMachineJob.
class const GetEdgeMachineJobResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource-specific properties for this resource.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetEdgeMachineJobResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetEdgeMachineJobResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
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
sealed class GetEdgeMachineJobResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetEdgeMachineJobResultPropertiesUnion item => item,
    EdgeMachineCollectLogJobPropertiesResponse item =>
      GetEdgeMachineJobResultPropertiesUnionAsEdgeMachineCollectLogJobPropertiesResponse(
        item,
      ),
    DownloadOsJobPropertiesResponse item =>
      GetEdgeMachineJobResultPropertiesUnionAsDownloadOsJobPropertiesResponse(
        item,
      ),
    ProvisionOsJobPropertiesResponse item =>
      GetEdgeMachineJobResultPropertiesUnionAsProvisionOsJobPropertiesResponse(
        item,
      ),
    EdgeMachineRemoteSupportJobPropertiesResponse item =>
      GetEdgeMachineJobResultPropertiesUnionAsEdgeMachineRemoteSupportJobPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetEdgeMachineJobResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetEdgeMachineJobResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'CollectLog' =>
      GetEdgeMachineJobResultPropertiesUnionAsEdgeMachineCollectLogJobPropertiesResponse(
        EdgeMachineCollectLogJobPropertiesResponse.fromMap(map),
      ),
    'DownloadOs' =>
      GetEdgeMachineJobResultPropertiesUnionAsDownloadOsJobPropertiesResponse(
        DownloadOsJobPropertiesResponse.fromMap(map),
      ),
    'ProvisionOs' =>
      GetEdgeMachineJobResultPropertiesUnionAsProvisionOsJobPropertiesResponse(
        ProvisionOsJobPropertiesResponse.fromMap(map),
      ),
    'RemoteSupport' =>
      GetEdgeMachineJobResultPropertiesUnionAsEdgeMachineRemoteSupportJobPropertiesResponse(
        EdgeMachineRemoteSupportJobPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetEdgeMachineJobResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetEdgeMachineJobResultPropertiesUnionAsEdgeMachineCollectLogJobPropertiesResponse(
  final EdgeMachineCollectLogJobPropertiesResponse value,
) extends GetEdgeMachineJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'CollectLog', ...value.toMap()};
}

final class const GetEdgeMachineJobResultPropertiesUnionAsDownloadOsJobPropertiesResponse(
  final DownloadOsJobPropertiesResponse value,
) extends GetEdgeMachineJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'DownloadOs', ...value.toMap()};
}

final class const GetEdgeMachineJobResultPropertiesUnionAsProvisionOsJobPropertiesResponse(
  final ProvisionOsJobPropertiesResponse value,
) extends GetEdgeMachineJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'ProvisionOs', ...value.toMap()};
}

final class const GetEdgeMachineJobResultPropertiesUnionAsEdgeMachineRemoteSupportJobPropertiesResponse(
  final EdgeMachineRemoteSupportJobPropertiesResponse value,
) extends GetEdgeMachineJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobType': 'RemoteSupport',
    ...value.toMap(),
  };
}
