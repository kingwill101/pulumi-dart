// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_default_action.dart';
import 'listener_mutual_authentication.dart';

/// Input properties used for looking up and filtering Listener resources.
class const ListenerState({
  /// Name of the Application-Layer Protocol Negotiation (ALPN) policy. Can be set if `protocol` is `TLS`. Valid values are `HTTP1Only`, `HTTP2Only`, `HTTP2Optional`, `HTTP2Preferred`, and `None`.
  final pulumi.Input<String?>? alpnPolicy,

  /// ARN of the listener.
  final pulumi.Input<String?>? arn,

  /// ARN of the default SSL server certificate. Exactly one certificate is required if the protocol is HTTPS. For adding additional SSL certificates, see the `aws.lb.ListenerCertificate` resource.
  final pulumi.Input<String?>? certificateArn,

  /// Configuration block for default actions. See below.
  final pulumi.Input<List<ListenerDefaultAction>?>? defaultActions,

  /// ARN of the load balancer.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? loadBalancerArn,

  /// The mutual authentication configuration information. See below.
  final pulumi.Input<ListenerMutualAuthentication?>? mutualAuthentication,

  /// Port on which the load balancer is listening. Not valid for Gateway Load Balancers.
  final pulumi.Input<int?>? port,

  /// Protocol for connections from clients to the load balancer. For Application Load Balancers, valid values are `HTTP` and `HTTPS`, with a default of `HTTP`. For Network Load Balancers, valid values are `TCP`, `TLS`, `UDP`, `TCP_UDP`, `QUIC`, and `TCP_QUIC`. Not valid to use `UDP` or `TCP_UDP` if dual-stack mode is enabled. Not valid to use `QUIC` or `TCP_QUIC` if security groups are configured or dual-stack mode is enabled. Not valid for Gateway Load Balancers.
  final pulumi.Input<String?>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Enables you to modify the header name of the `X-Amzn-Mtls-Clientcert` HTTP request header. Can only be set if protocol is `HTTPS` for Application Load Balancers.
  final pulumi.Input<String?>? routingHttpRequestXAmznMtlsClientcertHeaderName,

  /// Enables you to modify the header name of the `X-Amzn-Mtls-Clientcert-Issuer` HTTP request header. Can only be set if protocol is `HTTPS` for Application Load Balancers.
  final pulumi.Input<String?>?
  routingHttpRequestXAmznMtlsClientcertIssuerHeaderName,

  /// Enables you to modify the header name of the `X-Amzn-Mtls-Clientcert-Leaf` HTTP request header. Can only be set if protocol is `HTTPS` for Application Load Balancers.
  final pulumi.Input<String?>?
  routingHttpRequestXAmznMtlsClientcertLeafHeaderName,

  /// Enables you to modify the header name of the `X-Amzn-Mtls-Clientcert-Serial-Number` HTTP request header. Can only be set if protocol is `HTTPS` for Application Load Balancers.
  final pulumi.Input<String?>?
  routingHttpRequestXAmznMtlsClientcertSerialNumberHeaderName,

  /// Enables you to modify the header name of the `X-Amzn-Mtls-Clientcert-Subject` HTTP request header. Can only be set if protocol is `HTTPS` for Application Load Balancers.
  final pulumi.Input<String?>?
  routingHttpRequestXAmznMtlsClientcertSubjectHeaderName,

  /// Enables you to modify the header name of the `X-Amzn-Mtls-Clientcert-Validity` HTTP request header. Can only be set if protocol is `HTTPS` for Application Load Balancers.
  final pulumi.Input<String?>?
  routingHttpRequestXAmznMtlsClientcertValidityHeaderName,

  /// Enables you to modify the header name of the `X-Amzn-Tls-Cipher-Suite` HTTP request header. Can only be set if protocol is `HTTPS` for Application Load Balancers.
  final pulumi.Input<String?>? routingHttpRequestXAmznTlsCipherSuiteHeaderName,

  /// Enables you to modify the header name of the `X-Amzn-Tls-Version` HTTP request header. Can only be set if protocol is `HTTPS` for Application Load Balancers.
  final pulumi.Input<String?>? routingHttpRequestXAmznTlsVersionHeaderName,

  /// Specifies which headers the browser can expose to the requesting client. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. The only valid value is `true`.
  final pulumi.Input<String?>?
  routingHttpResponseAccessControlAllowCredentialsHeaderValue,

  /// Specifies which headers can be used during the request. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. Valid values are `*`, `Accept`, `Accept-Language`, `Cache-Control`, `Content-Language`, `Content-Length`, `Content-Type`, `Expires`, `Last-Modified`, `Pragma`. Dependent on your use-case other headers can be exposed and then set as a value consult the Access-Control-Allow-Headers documentation.
  final pulumi.Input<String?>?
  routingHttpResponseAccessControlAllowHeadersHeaderValue,

  /// Set which HTTP methods are allowed when accessing the server from a different origin. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. Valid values are `GET`, `HEAD`, `POST`, `DELETE`, `CONNECT`, `OPTIONS`, `TRACE` or `PATCH`.
  final pulumi.Input<String?>?
  routingHttpResponseAccessControlAllowMethodsHeaderValue,

  /// Specifies which origins are allowed to access the server. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. A valid value is a URI, eg: `https://example.com`.
  final pulumi.Input<String?>?
  routingHttpResponseAccessControlAllowOriginHeaderValue,

  /// Specifies whether the browser should include credentials such as cookies or authentication when making requests. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. Valid values are `*`, `Cache-Control`, `Content-Language`, `Content-Length`, `Content-Type`, `Expires`, `Last-Modified`, or `Pragma`. Dependent on your use-case other headers can be exposed, consult the Access-Control-Expose-Headers documentation.
  final pulumi.Input<String?>?
  routingHttpResponseAccessControlExposeHeadersHeaderValue,

  /// Specifies how long the results of a preflight request can be cached, in seconds. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. Valid values are between `0` and `86400`. This value is browser specific, consult the Access-Control-Max-Age documentation.
  final pulumi.Input<String?>?
  routingHttpResponseAccessControlMaxAgeHeaderValue,

  /// Specifies restrictions enforced by the browser to help minimize the risk of certain types of security threats. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. Values for this are extensive, and can be impactful when set, consult Content-Security-Policy documentation.
  final pulumi.Input<String?>?
  routingHttpResponseContentSecurityPolicyHeaderValue,

  /// Enables you to allow or remove the HTTP response server header. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. Valid values are `true` or `false`.
  final pulumi.Input<bool?>? routingHttpResponseServerEnabled,

  /// Informs browsers that the site should only be accessed using HTTPS, and that any future attempts to access it using HTTP should automatically be converted to HTTPS. Default values are `max-age=31536000; includeSubDomains; preload` consult the Strict-Transport-Security documentation for further details.
  final pulumi.Input<String?>?
  routingHttpResponseStrictTransportSecurityHeaderValue,

  /// Indicates whether the MIME types advertised in the Content-Type headers should be followed and not be changed. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. The only valid value is `nosniff`.
  final pulumi.Input<String?>?
  routingHttpResponseXContentTypeOptionsHeaderValue,

  /// Indicates whether the browser is allowed to render a page in a frame, iframe, embed or object. Can only be set if protocol is `HTTP` or `HTTPS` for Application Load Balancers. Not supported for Network Load Balancer, or with a Gateway Load Balancer. The only valid values are `DENY`, `SAMEORIGIN`, or `ALLOW-FROM https://example.com`.
  final pulumi.Input<String?>? routingHttpResponseXFrameOptionsHeaderValue,

  /// Name of the SSL Policy for the listener. Required if `protocol` is `HTTPS` or `TLS`. Default is `ELBSecurityPolicy-2016-08`.
  final pulumi.Input<String?>? sslPolicy,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// &gt; **Note::** When a `Name` key is specified in the map, the AWS Console maps the value to the `Name Tag` column value inside the `Listener Rules` table within a specific load balancer listener page. Otherwise, the value resolves to `Default`.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// TCP idle timeout value in seconds. Can only be set if protocol is `TCP` on Network Load Balancer, or with a Gateway Load Balancer. Not supported for Application Load Balancers. Valid values are between `60` and `6000` inclusive. Default: `350`.
  final pulumi.Input<int?>? tcpIdleTimeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alpnPolicy': ?alpnPolicy,
      'arn': ?arn,
      'certificateArn': ?certificateArn,
      'defaultActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListenerDefaultAction>,
            List<Map<String, dynamic>>
          >(
            defaultActions,
            (value) =>
                pulumi.Input.encodeList<
                  ListenerDefaultAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerArn': ?loadBalancerArn,
      'mutualAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerMutualAuthentication,
            Map<String, dynamic>
          >(mutualAuthentication, (value) => value.toMap()),
      'port': ?port,
      'protocol': ?protocol,
      'region': ?region,
      'routingHttpRequestXAmznMtlsClientcertHeaderName':
          ?routingHttpRequestXAmznMtlsClientcertHeaderName,
      'routingHttpRequestXAmznMtlsClientcertIssuerHeaderName':
          ?routingHttpRequestXAmznMtlsClientcertIssuerHeaderName,
      'routingHttpRequestXAmznMtlsClientcertLeafHeaderName':
          ?routingHttpRequestXAmznMtlsClientcertLeafHeaderName,
      'routingHttpRequestXAmznMtlsClientcertSerialNumberHeaderName':
          ?routingHttpRequestXAmznMtlsClientcertSerialNumberHeaderName,
      'routingHttpRequestXAmznMtlsClientcertSubjectHeaderName':
          ?routingHttpRequestXAmznMtlsClientcertSubjectHeaderName,
      'routingHttpRequestXAmznMtlsClientcertValidityHeaderName':
          ?routingHttpRequestXAmznMtlsClientcertValidityHeaderName,
      'routingHttpRequestXAmznTlsCipherSuiteHeaderName':
          ?routingHttpRequestXAmznTlsCipherSuiteHeaderName,
      'routingHttpRequestXAmznTlsVersionHeaderName':
          ?routingHttpRequestXAmznTlsVersionHeaderName,
      'routingHttpResponseAccessControlAllowCredentialsHeaderValue':
          ?routingHttpResponseAccessControlAllowCredentialsHeaderValue,
      'routingHttpResponseAccessControlAllowHeadersHeaderValue':
          ?routingHttpResponseAccessControlAllowHeadersHeaderValue,
      'routingHttpResponseAccessControlAllowMethodsHeaderValue':
          ?routingHttpResponseAccessControlAllowMethodsHeaderValue,
      'routingHttpResponseAccessControlAllowOriginHeaderValue':
          ?routingHttpResponseAccessControlAllowOriginHeaderValue,
      'routingHttpResponseAccessControlExposeHeadersHeaderValue':
          ?routingHttpResponseAccessControlExposeHeadersHeaderValue,
      'routingHttpResponseAccessControlMaxAgeHeaderValue':
          ?routingHttpResponseAccessControlMaxAgeHeaderValue,
      'routingHttpResponseContentSecurityPolicyHeaderValue':
          ?routingHttpResponseContentSecurityPolicyHeaderValue,
      'routingHttpResponseServerEnabled': ?routingHttpResponseServerEnabled,
      'routingHttpResponseStrictTransportSecurityHeaderValue':
          ?routingHttpResponseStrictTransportSecurityHeaderValue,
      'routingHttpResponseXContentTypeOptionsHeaderValue':
          ?routingHttpResponseXContentTypeOptionsHeaderValue,
      'routingHttpResponseXFrameOptionsHeaderValue':
          ?routingHttpResponseXFrameOptionsHeaderValue,
      'sslPolicy': ?sslPolicy,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tcpIdleTimeoutSeconds': ?tcpIdleTimeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alpnPolicy: pulumi.decodeOptionalInput(
        map['alpnPolicy'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      defaultActions: pulumi.decodeOptionalInput(
        map['defaultActions'],
        (value) =>
            pulumi.decodeObjectList(value, ListenerDefaultAction.fromMap),
      ),
      loadBalancerArn: pulumi.decodeOptionalInput(
        map['loadBalancerArn'],
        pulumi.decodeString,
      ),
      mutualAuthentication: pulumi.decodeOptionalObjectInput(
        map['mutualAuthentication'],
        ListenerMutualAuthentication.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingHttpRequestXAmznMtlsClientcertHeaderName: pulumi
          .decodeOptionalInput(
            map['routingHttpRequestXAmznMtlsClientcertHeaderName'],
            pulumi.decodeString,
          ),
      routingHttpRequestXAmznMtlsClientcertIssuerHeaderName: pulumi
          .decodeOptionalInput(
            map['routingHttpRequestXAmznMtlsClientcertIssuerHeaderName'],
            pulumi.decodeString,
          ),
      routingHttpRequestXAmznMtlsClientcertLeafHeaderName: pulumi
          .decodeOptionalInput(
            map['routingHttpRequestXAmznMtlsClientcertLeafHeaderName'],
            pulumi.decodeString,
          ),
      routingHttpRequestXAmznMtlsClientcertSerialNumberHeaderName: pulumi
          .decodeOptionalInput(
            map['routingHttpRequestXAmznMtlsClientcertSerialNumberHeaderName'],
            pulumi.decodeString,
          ),
      routingHttpRequestXAmznMtlsClientcertSubjectHeaderName: pulumi
          .decodeOptionalInput(
            map['routingHttpRequestXAmznMtlsClientcertSubjectHeaderName'],
            pulumi.decodeString,
          ),
      routingHttpRequestXAmznMtlsClientcertValidityHeaderName: pulumi
          .decodeOptionalInput(
            map['routingHttpRequestXAmznMtlsClientcertValidityHeaderName'],
            pulumi.decodeString,
          ),
      routingHttpRequestXAmznTlsCipherSuiteHeaderName: pulumi
          .decodeOptionalInput(
            map['routingHttpRequestXAmznTlsCipherSuiteHeaderName'],
            pulumi.decodeString,
          ),
      routingHttpRequestXAmznTlsVersionHeaderName: pulumi.decodeOptionalInput(
        map['routingHttpRequestXAmznTlsVersionHeaderName'],
        pulumi.decodeString,
      ),
      routingHttpResponseAccessControlAllowCredentialsHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseAccessControlAllowCredentialsHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseAccessControlAllowHeadersHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseAccessControlAllowHeadersHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseAccessControlAllowMethodsHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseAccessControlAllowMethodsHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseAccessControlAllowOriginHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseAccessControlAllowOriginHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseAccessControlExposeHeadersHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseAccessControlExposeHeadersHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseAccessControlMaxAgeHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseAccessControlMaxAgeHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseContentSecurityPolicyHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseContentSecurityPolicyHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseServerEnabled: pulumi.decodeOptionalInput(
        map['routingHttpResponseServerEnabled'],
        pulumi.decodeBool,
      ),
      routingHttpResponseStrictTransportSecurityHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseStrictTransportSecurityHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseXContentTypeOptionsHeaderValue: pulumi
          .decodeOptionalInput(
            map['routingHttpResponseXContentTypeOptionsHeaderValue'],
            pulumi.decodeString,
          ),
      routingHttpResponseXFrameOptionsHeaderValue: pulumi.decodeOptionalInput(
        map['routingHttpResponseXFrameOptionsHeaderValue'],
        pulumi.decodeString,
      ),
      sslPolicy: pulumi.decodeOptionalInput(
        map['sslPolicy'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tcpIdleTimeoutSeconds: pulumi.decodeOptionalInput(
        map['tcpIdleTimeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
