// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_properties.dart';

/// {@template pulumi_portal_tenant_configuration_args_doc}
/// The set of arguments for TenantConfiguration.
/// {@endtemplate}
/// {@macro pulumi_portal_tenant_configuration_args_doc}
class const TenantConfigurationArgs({
  /// The name of the Configuration
  final pulumi.Input<String?>? configurationName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ConfigurationProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': ?configurationName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConfigurationProperties.fromMap,
      ),
    );
  }
}
