import 'package:pulumi/pulumi.dart' as pulumi;

import 'nacos_component_response.dart';
import 'spring_boot_admin_component_response.dart';
import 'spring_cloud_config_component_response.dart';
import 'spring_cloud_eureka_component_response.dart';
import 'spring_cloud_gateway_component_response.dart';
import 'system_data_response.dart';

/// Result data returned by getJavaComponent.
class const GetJavaComponentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Java Component resource specific properties
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetJavaComponentResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetJavaComponentResultPropertiesUnion.fromValue,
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

/// Typed variants selected by the 'componentType' wire property.
sealed class GetJavaComponentResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetJavaComponentResultPropertiesUnion item => item,
    NacosComponentResponse item =>
      GetJavaComponentResultPropertiesUnionAsNacosComponentResponse(item),
    SpringBootAdminComponentResponse item =>
      GetJavaComponentResultPropertiesUnionAsSpringBootAdminComponentResponse(
        item,
      ),
    SpringCloudConfigComponentResponse item =>
      GetJavaComponentResultPropertiesUnionAsSpringCloudConfigComponentResponse(
        item,
      ),
    SpringCloudEurekaComponentResponse item =>
      GetJavaComponentResultPropertiesUnionAsSpringCloudEurekaComponentResponse(
        item,
      ),
    SpringCloudGatewayComponentResponse item =>
      GetJavaComponentResultPropertiesUnionAsSpringCloudGatewayComponentResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetJavaComponentResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetJavaComponentResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['componentType']) {
    'Nacos' => GetJavaComponentResultPropertiesUnionAsNacosComponentResponse(
      NacosComponentResponse.fromMap(map),
    ),
    'SpringBootAdmin' =>
      GetJavaComponentResultPropertiesUnionAsSpringBootAdminComponentResponse(
        SpringBootAdminComponentResponse.fromMap(map),
      ),
    'SpringCloudConfig' =>
      GetJavaComponentResultPropertiesUnionAsSpringCloudConfigComponentResponse(
        SpringCloudConfigComponentResponse.fromMap(map),
      ),
    'SpringCloudEureka' =>
      GetJavaComponentResultPropertiesUnionAsSpringCloudEurekaComponentResponse(
        SpringCloudEurekaComponentResponse.fromMap(map),
      ),
    'SpringCloudGateway' =>
      GetJavaComponentResultPropertiesUnionAsSpringCloudGatewayComponentResponse(
        SpringCloudGatewayComponentResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetJavaComponentResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetJavaComponentResultPropertiesUnionAsNacosComponentResponse(
  final NacosComponentResponse value,
) extends GetJavaComponentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'componentType': 'Nacos', ...value.toMap()};
}

final class const GetJavaComponentResultPropertiesUnionAsSpringBootAdminComponentResponse(
  final SpringBootAdminComponentResponse value,
) extends GetJavaComponentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'componentType': 'SpringBootAdmin',
    ...value.toMap(),
  };
}

final class const GetJavaComponentResultPropertiesUnionAsSpringCloudConfigComponentResponse(
  final SpringCloudConfigComponentResponse value,
) extends GetJavaComponentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'componentType': 'SpringCloudConfig',
    ...value.toMap(),
  };
}

final class const GetJavaComponentResultPropertiesUnionAsSpringCloudEurekaComponentResponse(
  final SpringCloudEurekaComponentResponse value,
) extends GetJavaComponentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'componentType': 'SpringCloudEureka',
    ...value.toMap(),
  };
}

final class const GetJavaComponentResultPropertiesUnionAsSpringCloudGatewayComponentResponse(
  final SpringCloudGatewayComponentResponse value,
) extends GetJavaComponentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'componentType': 'SpringCloudGateway',
    ...value.toMap(),
  };
}
