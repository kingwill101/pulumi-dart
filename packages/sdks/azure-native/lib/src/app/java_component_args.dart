import 'package:pulumi/pulumi.dart' as pulumi;

import 'nacos_component.dart';
import 'spring_boot_admin_component.dart';
import 'spring_cloud_config_component.dart';
import 'spring_cloud_eureka_component.dart';
import 'spring_cloud_gateway_component.dart';

/// {@template pulumi_app_java_component_args_doc}
/// The set of arguments for JavaComponent.
/// {@endtemplate}
/// {@macro pulumi_app_java_component_args_doc}
class const JavaComponentArgs({
  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// Name of the Java Component.
  final pulumi.Input<String?>? name,

  /// Java Component resource specific properties
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<JavaComponentArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<JavaComponentArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : JavaComponentArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'name': ?name,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'componentType' wire property.
sealed class JavaComponentArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JavaComponentArgsPropertiesUnion item => item,
    NacosComponent item => JavaComponentArgsPropertiesUnionAsNacosComponent(
      item,
    ),
    SpringBootAdminComponent item =>
      JavaComponentArgsPropertiesUnionAsSpringBootAdminComponent(item),
    SpringCloudConfigComponent item =>
      JavaComponentArgsPropertiesUnionAsSpringCloudConfigComponent(item),
    SpringCloudEurekaComponent item =>
      JavaComponentArgsPropertiesUnionAsSpringCloudEurekaComponent(item),
    SpringCloudGatewayComponent item =>
      JavaComponentArgsPropertiesUnionAsSpringCloudGatewayComponent(item),
    Map map => pulumi.decodeObject(
      map,
      JavaComponentArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JavaComponentArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['componentType']) {
    'Nacos' => JavaComponentArgsPropertiesUnionAsNacosComponent(
      NacosComponent.fromMap(map),
    ),
    'SpringBootAdmin' =>
      JavaComponentArgsPropertiesUnionAsSpringBootAdminComponent(
        SpringBootAdminComponent.fromMap(map),
      ),
    'SpringCloudConfig' =>
      JavaComponentArgsPropertiesUnionAsSpringCloudConfigComponent(
        SpringCloudConfigComponent.fromMap(map),
      ),
    'SpringCloudEureka' =>
      JavaComponentArgsPropertiesUnionAsSpringCloudEurekaComponent(
        SpringCloudEurekaComponent.fromMap(map),
      ),
    'SpringCloudGateway' =>
      JavaComponentArgsPropertiesUnionAsSpringCloudGatewayComponent(
        SpringCloudGatewayComponent.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown JavaComponentArgsPropertiesUnion discriminator',
    ),
  };
}

final class const JavaComponentArgsPropertiesUnionAsNacosComponent(
  final NacosComponent value,
) extends JavaComponentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'componentType': 'Nacos', ...value.toMap()};
}

final class const JavaComponentArgsPropertiesUnionAsSpringBootAdminComponent(
  final SpringBootAdminComponent value,
) extends JavaComponentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'componentType': 'SpringBootAdmin',
    ...value.toMap(),
  };
}

final class const JavaComponentArgsPropertiesUnionAsSpringCloudConfigComponent(
  final SpringCloudConfigComponent value,
) extends JavaComponentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'componentType': 'SpringCloudConfig',
    ...value.toMap(),
  };
}

final class const JavaComponentArgsPropertiesUnionAsSpringCloudEurekaComponent(
  final SpringCloudEurekaComponent value,
) extends JavaComponentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'componentType': 'SpringCloudEureka',
    ...value.toMap(),
  };
}

final class const JavaComponentArgsPropertiesUnionAsSpringCloudGatewayComponent(
  final SpringCloudGatewayComponent value,
) extends JavaComponentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'componentType': 'SpringCloudGateway',
    ...value.toMap(),
  };
}
