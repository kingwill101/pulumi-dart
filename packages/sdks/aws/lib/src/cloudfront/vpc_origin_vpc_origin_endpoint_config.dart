// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_origin_vpc_origin_endpoint_config_origin_ssl_protocols.dart';

class const VpcOriginVpcOriginEndpointConfig({
  /// The VPC origin ARN.
  required final pulumi.Input<String> arn,

  /// The HTTP port for the CloudFront VPC origin endpoint configuration.
  required final pulumi.Input<int> httpPort,

  /// The HTTPS port for the CloudFront VPC origin endpoint configuration.
  required final pulumi.Input<int> httpsPort,

  /// The name of the CloudFront VPC origin endpoint configuration.
  required final pulumi.Input<String> name,

  /// The origin protocol policy for the CloudFront VPC origin endpoint configuration.
  required final pulumi.Input<String> originProtocolPolicy,

  /// A complex type that contains information about the SSL/TLS protocols that CloudFront can use when establishing an HTTPS connection with your origin.
  required final pulumi.Input<
    VpcOriginVpcOriginEndpointConfigOriginSslProtocols
  >
  originSslProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'httpPort': httpPort,
      'httpsPort': httpsPort,
      'name': name,
      'originProtocolPolicy': originProtocolPolicy,
      'originSslProtocols':
          pulumi.Input.mapInputValue<
            VpcOriginVpcOriginEndpointConfigOriginSslProtocols,
            Map<String, dynamic>
          >(originSslProtocols, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      httpPort: pulumi.decodeInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeInput(map['httpsPort'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      originProtocolPolicy: pulumi.decodeInput(
        map['originProtocolPolicy'],
        pulumi.decodeString,
      ),
      originSslProtocols: pulumi.decodeObjectInput(
        map['originSslProtocols'],
        VpcOriginVpcOriginEndpointConfigOriginSslProtocols.fromMap,
      ),
    );
  }
}
