// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_portal_get_tenant_configuration_args_doc}
/// Arguments for getTenantConfiguration.
/// {@endtemplate}
/// {@macro pulumi_portal_get_tenant_configuration_args_doc}
class const GetTenantConfigurationArgs({
  /// The name of the Configuration
  required final pulumi.Input<String> configurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configurationName': configurationName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
