// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_control_organization_intelligence_config_get_control_organization_intelligence_config_args_doc}
/// Arguments for getControlOrganizationIntelligenceConfig.
/// {@endtemplate}
/// {@macro pulumi_storage_get_control_organization_intelligence_config_get_control_organization_intelligence_config_args_doc}
class const GetControlOrganizationIntelligenceConfigArgs({
  /// Identifier of the GCP Organization. For GCP org, this field should be organization number.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
