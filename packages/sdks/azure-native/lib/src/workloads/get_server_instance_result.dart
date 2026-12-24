import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_data_response.dart';
import 'excel_performance_data_response.dart';
import 'native_performance_data_response.dart';
import 'sapmigrate_error_server_instance_response.dart';
import 'system_data_response.dart';

/// Result data returned by getServerInstance.
class const GetServerInstanceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Configuration data for this server instance.
  final ConfigurationDataResponse? configurationData,

  /// Defines the errors related to SAP Instance resource.
  final SAPMigrateErrorServerInstanceResponse? errors,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// This is the Instance SID for ASCS/AP/DB instance.  An SAP system with HANA database for example could have a different SID for database Instance than that of ASCS instance.
  final String? instanceSid,

  /// The name of the resource
  final String? name,

  /// This is Operating System on which the host server is running.
  final String? operatingSystem,

  /// Configuration data for this server instance.
  final dynamic performanceData,

  /// Defines the provisioning states.
  final String? provisioningState,

  /// Defines the type SAP instance on this server instance.
  final String? sapInstanceType,

  /// This is the SAP Application Component; e.g. SAP S/4HANA 2022, SAP ERP ENHANCE PACKAGE.
  final String? sapProduct,

  /// Provide the product version of the SAP product.
  final String? sapProductVersion,

  /// This is the Virtual Machine Name of the SAP system. Add all the virtual machines attached to an SAP system which you wish to migrate to Azure. Keeping this not equal to ID as for single tier all InstanceTypes would be on same server, leading to multiple resources with same servername.
  final String? serverName,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [performanceData].
  GetServerInstanceResultPerformanceDataUnion? get performanceDataValue =>
      pulumi.decodeOptional(
        performanceData,
        GetServerInstanceResultPerformanceDataUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configurationData': ?configurationData?.toMap(),
      'errors': ?errors?.toMap(),
      'id': ?id,
      'instanceSid': ?instanceSid,
      'name': ?name,
      'operatingSystem': ?operatingSystem,
      'performanceData': ?performanceData,
      'provisioningState': ?provisioningState,
      'sapInstanceType': ?sapInstanceType,
      'sapProduct': ?sapProduct,
      'sapProductVersion': ?sapProductVersion,
      'serverName': ?serverName,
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
      configurationData: pulumi.decodeNullableObject(
        map['configurationData'],
        ConfigurationDataResponse.fromMap,
      ),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        SAPMigrateErrorServerInstanceResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceSid: pulumi.decodeOptional(
        map['instanceSid'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operatingSystem: pulumi.decodeOptional(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      performanceData: pulumi.decodeOptional(
        map['performanceData'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sapInstanceType: pulumi.decodeOptional(
        map['sapInstanceType'],
        pulumi.decodeString,
      ),
      sapProduct: pulumi.decodeOptional(map['sapProduct'], pulumi.decodeString),
      sapProductVersion: pulumi.decodeOptional(
        map['sapProductVersion'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptional(map['serverName'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'dataSource' wire property.
sealed class GetServerInstanceResultPerformanceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetServerInstanceResultPerformanceDataUnion item => item,
    ExcelPerformanceDataResponse item =>
      GetServerInstanceResultPerformanceDataUnionAsExcelPerformanceDataResponse(
        item,
      ),
    NativePerformanceDataResponse item =>
      GetServerInstanceResultPerformanceDataUnionAsNativePerformanceDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetServerInstanceResultPerformanceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetServerInstanceResultPerformanceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataSource']) {
    'Excel' =>
      GetServerInstanceResultPerformanceDataUnionAsExcelPerformanceDataResponse(
        ExcelPerformanceDataResponse.fromMap(map),
      ),
    'Native' =>
      GetServerInstanceResultPerformanceDataUnionAsNativePerformanceDataResponse(
        NativePerformanceDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetServerInstanceResultPerformanceDataUnion discriminator',
    ),
  };
}

final class const GetServerInstanceResultPerformanceDataUnionAsExcelPerformanceDataResponse(
  final ExcelPerformanceDataResponse value,
) extends GetServerInstanceResultPerformanceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'dataSource': 'Excel', ...value.toMap()};
}

final class const GetServerInstanceResultPerformanceDataUnionAsNativePerformanceDataResponse(
  final NativePerformanceDataResponse value,
) extends GetServerInstanceResultPerformanceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'dataSource': 'Native', ...value.toMap()};
}
