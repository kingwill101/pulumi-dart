// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerTlsPolicyMtlsPolicyClientValidationCaCertificateProviderInstance({
  /// Plugin instance name, used to locate and load CertificateProvider instance configuration. Set to "googleCloudPrivateSpiffe" to use Certificate Authority Service certificate provider instance.
  required final pulumi.Input<String> pluginInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pluginInstance': pluginInstance};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pluginInstance: pulumi.decodeInput(
        map['pluginInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
