// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the PrometheusHaCluster provider properties.
class const PrometheusHaClusterProviderInstancePropertiesResponse({
  /// Gets or sets the clusterName.
  final pulumi.Input<String?>? clusterName,

  /// Gets or sets the target machine name.
  final pulumi.Input<String?>? hostname,

  /// URL of the Node Exporter endpoint.
  final pulumi.Input<String?>? prometheusUrl,

  /// The provider type. For example, the value can be SapHana.
  /// Expected value is 'PrometheusHaCluster'.
  required final pulumi.Input<String> providerType,

  /// Gets or sets the cluster sid.
  final pulumi.Input<String?>? sid,

  /// Gets or sets the blob URI to SSL certificate for the HA cluster exporter.
  final pulumi.Input<String?>? sslCertificateUri,

  /// Gets or sets certificate preference if secure communication is enabled.
  final pulumi.Input<String?>? sslPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'hostname': ?hostname,
      'prometheusUrl': ?prometheusUrl,
      'providerType': providerType,
      'sid': ?sid,
      'sslCertificateUri': ?sslCertificateUri,
      'sslPreference': ?sslPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      prometheusUrl: pulumi.decodeOptionalInput(
        map['prometheusUrl'],
        pulumi.decodeString,
      ),
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
      sslCertificateUri: pulumi.decodeOptionalInput(
        map['sslCertificateUri'],
        pulumi.decodeString,
      ),
      sslPreference: pulumi.decodeOptionalInput(
        map['sslPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
