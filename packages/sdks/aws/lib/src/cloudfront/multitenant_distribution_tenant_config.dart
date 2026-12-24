// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_tenant_config_parameter_definition.dart';

class const MultitenantDistributionTenantConfig({
  /// One or more parameter definitions for the tenant configuration. See Parameter Definition below.
  final pulumi.Input<
    List<MultitenantDistributionTenantConfigParameterDefinition>?
  >?
  parameterDefinitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionTenantConfigParameterDefinition>,
            List<Map<String, dynamic>>
          >(
            parameterDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionTenantConfigParameterDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterDefinitions: pulumi.decodeOptionalInput(
        map['parameterDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionTenantConfigParameterDefinition.fromMap,
        ),
      ),
    );
  }
}
