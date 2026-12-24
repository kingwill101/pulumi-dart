// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainEndpointOptions({
  /// Enables or disables the requirement that all requests to the domain arrive over HTTPS.
  final pulumi.Input<bool?>? enforceHttps,

  /// The minimum required TLS version. See the [AWS documentation](https://docs.aws.amazon.com/cloudsearch/latest/developerguide/API_DomainEndpointOptions.html) for valid values.
  final pulumi.Input<String?>? tlsSecurityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforceHttps': ?enforceHttps,
      'tlsSecurityPolicy': ?tlsSecurityPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforceHttps: pulumi.decodeOptionalInput(
        map['enforceHttps'],
        pulumi.decodeBool,
      ),
      tlsSecurityPolicy: pulumi.decodeOptionalInput(
        map['tlsSecurityPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
