// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings for the CORS configuration of the service instance.
class const ServiceCorsConfigurationInfoResponse({
  /// If credentials are allowed via CORS.
  final pulumi.Input<bool?>? allowCredentials,

  /// The headers to be allowed via CORS.
  final pulumi.Input<List<String>?>? headers,

  /// The max age to be allowed via CORS.
  final pulumi.Input<double?>? maxAge,

  /// The methods to be allowed via CORS.
  final pulumi.Input<List<String>?>? methods,

  /// The origins to be allowed via CORS.
  final pulumi.Input<List<String>?>? origins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentials': ?allowCredentials,
      'headers': ?headers,
      'maxAge': ?maxAge,
      'methods': ?methods,
      'origins': ?origins,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCredentials: pulumi.decodeOptionalInput(
        map['allowCredentials'],
        pulumi.decodeBool,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeNumber),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      origins: pulumi.decodeOptionalInput(
        map['origins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
