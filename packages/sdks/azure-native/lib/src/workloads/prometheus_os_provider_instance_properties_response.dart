// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the PrometheusOS provider properties.
class const PrometheusOsProviderInstancePropertiesResponse({
  /// URL of the Node Exporter endpoint
  final pulumi.Input<String?>? prometheusUrl,

  /// The provider type. For example, the value can be SapHana.
  /// Expected value is 'PrometheusOS'.
  required final pulumi.Input<String> providerType,

  /// Gets or sets the SAP System Identifier
  final pulumi.Input<String?>? sapSid,

  /// Gets or sets the blob URI to SSL certificate for the prometheus node exporter.
  final pulumi.Input<String?>? sslCertificateUri,

  /// Gets or sets certificate preference if secure communication is enabled.
  final pulumi.Input<String?>? sslPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prometheusUrl': ?prometheusUrl,
      'providerType': providerType,
      'sapSid': ?sapSid,
      'sslCertificateUri': ?sslCertificateUri,
      'sslPreference': ?sslPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prometheusUrl: pulumi.decodeOptionalInput(
        map['prometheusUrl'],
        pulumi.decodeString,
      ),
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      sapSid: pulumi.decodeOptionalInput(map['sapSid'], pulumi.decodeString),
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
