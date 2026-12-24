// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_tenant_config_parameter_definition_definition.dart';

class const MultitenantDistributionTenantConfigParameterDefinition({
  /// Definition of the parameter schema. See Parameter Definition Schema below.
  final pulumi.Input<
    List<MultitenantDistributionTenantConfigParameterDefinitionDefinition>?
  >?
  definitions,

  /// Name of the parameter.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              MultitenantDistributionTenantConfigParameterDefinitionDefinition
            >,
            List<Map<String, dynamic>>
          >(
            definitions,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionTenantConfigParameterDefinitionDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitions: pulumi.decodeOptionalInput(
        map['definitions'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionTenantConfigParameterDefinitionDefinition
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
