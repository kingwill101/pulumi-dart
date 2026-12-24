// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tlssecurity_policy_enum_value_response.dart';

/// Definition of DomainEndpointOptions
class const DomainEndpointOptionsResponse({
  /// &lt;p&gt;The fully qualified URL for the custom endpoint.&lt;/p&gt;
  final pulumi.Input<String?>? customEndpoint,

  /// &lt;p&gt;The ARN for your security certificate, managed in Amazon Web Services Certificate Manager (ACM).&lt;/p&gt;
  final pulumi.Input<String?>? customEndpointCertificateArn,

  /// &lt;p&gt;Whether to enable a custom endpoint for the domain.&lt;/p&gt;
  final pulumi.Input<bool?>? customEndpointEnabled,

  /// &lt;p&gt;True to require that all traffic to the domain arrive over HTTPS.&lt;/p&gt;
  final pulumi.Input<bool?>? enforceHTTPS,

  /// &lt;p&gt;Specify the TLS security policy to apply to the HTTPS endpoint of the domain. The policy can be one of the following values:&lt;/p&gt; &lt;ul&gt; &lt;li&gt; &lt;p&gt; &lt;b&gt;Policy-Min-TLS-1-0-2019-07:&lt;/b&gt; TLS security policy that supports TLS version 1.0 to TLS version 1.2&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt; &lt;b&gt;Policy-Min-TLS-1-2-2019-07:&lt;/b&gt; TLS security policy that supports only TLS version 1.2&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt; &lt;b&gt;Policy-Min-TLS-1-2-PFS-2023-10:&lt;/b&gt; TLS security policy that supports TLS version 1.2 to TLS version 1.3 with perfect forward secrecy cipher suites&lt;/p&gt; &lt;/li&gt; &lt;/ul&gt;
  final pulumi.Input<TLSSecurityPolicyEnumValueResponse?>? tlsSecurityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customEndpoint': ?customEndpoint,
      'customEndpointCertificateArn': ?customEndpointCertificateArn,
      'customEndpointEnabled': ?customEndpointEnabled,
      'enforceHTTPS': ?enforceHTTPS,
      'tlsSecurityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            TLSSecurityPolicyEnumValueResponse,
            Map<String, dynamic>
          >(tlsSecurityPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customEndpoint: pulumi.decodeOptionalInput(
        map['customEndpoint'],
        pulumi.decodeString,
      ),
      customEndpointCertificateArn: pulumi.decodeOptionalInput(
        map['customEndpointCertificateArn'],
        pulumi.decodeString,
      ),
      customEndpointEnabled: pulumi.decodeOptionalInput(
        map['customEndpointEnabled'],
        pulumi.decodeBool,
      ),
      enforceHTTPS: pulumi.decodeOptionalInput(
        map['enforceHTTPS'],
        pulumi.decodeBool,
      ),
      tlsSecurityPolicy: pulumi.decodeOptionalObjectInput(
        map['tlsSecurityPolicy'],
        TLSSecurityPolicyEnumValueResponse.fromMap,
      ),
    );
  }
}
