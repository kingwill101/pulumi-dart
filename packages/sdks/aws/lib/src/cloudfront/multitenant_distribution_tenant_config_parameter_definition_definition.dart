// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_tenant_config_parameter_definition_definition_string_schema.dart';

class const MultitenantDistributionTenantConfigParameterDefinitionDefinition({
  /// String schema configuration. See String Schema below.
  final pulumi.Input<
    List<
      MultitenantDistributionTenantConfigParameterDefinitionDefinitionStringSchema
    >?
  >?
  stringSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringSchemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              MultitenantDistributionTenantConfigParameterDefinitionDefinitionStringSchema
            >,
            List<Map<String, dynamic>>
          >(
            stringSchemas,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionTenantConfigParameterDefinitionDefinitionStringSchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stringSchemas: pulumi.decodeOptionalInput(
        map['stringSchemas'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionTenantConfigParameterDefinitionDefinitionStringSchema
              .fromMap,
        ),
      ),
    );
  }
}
