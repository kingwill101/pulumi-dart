// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateManagedConfiguration properties.
class const AkriConnectorTemplateManagedConfigurationResponse({
  /// The managed configuration settings.
  required final pulumi.Input<dynamic> managedConfigurationSettings,

  /// Runtime configuration types.
  /// Expected value is 'ManagedConfiguration'.
  required final pulumi.Input<String> runtimeConfigurationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedConfigurationSettings': managedConfigurationSettings,
      'runtimeConfigurationType': runtimeConfigurationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedConfigurationSettings: pulumi.decodeInput(
        map['managedConfigurationSettings'],
        (value) => value,
      ),
      runtimeConfigurationType: pulumi.decodeInput(
        map['runtimeConfigurationType'],
        pulumi.decodeString,
      ),
    );
  }
}
