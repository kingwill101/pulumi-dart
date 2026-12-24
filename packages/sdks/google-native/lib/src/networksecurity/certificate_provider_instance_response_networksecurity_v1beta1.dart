// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification of a TLS certificate provider instance. Workloads may have one or more CertificateProvider instances (plugins) and one of them is enabled and configured by specifying this message. Workloads use the values from this message to locate and load the CertificateProvider instance configuration.
class const CertificateProviderInstanceResponseNetworksecurityV1beta1({
  /// Plugin instance name, used to locate and load CertificateProvider instance configuration. Set to "google_cloud_private_spiffe" to use Certificate Authority Service certificate provider instance.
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
