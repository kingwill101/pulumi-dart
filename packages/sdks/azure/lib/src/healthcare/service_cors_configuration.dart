// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceCorsConfiguration({
  /// (Boolean) If credentials are allowed via CORS.
  final pulumi.Input<bool?>? allowCredentials,

  /// A set of headers to be allowed via CORS.
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// The methods to be allowed via CORS. Possible values are `DELETE`, `GET`, `HEAD`, `MERGE`, `POST`, `OPTIONS`, `PATCH` and `PUT`.
  final pulumi.Input<List<String>?>? allowedMethods,

  /// A set of origins to be allowed via CORS.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// The max age to be allowed via CORS.
  final pulumi.Input<int?>? maxAgeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentials': ?allowCredentials,
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': ?allowedMethods,
      'allowedOrigins': ?allowedOrigins,
      'maxAgeInSeconds': ?maxAgeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCredentials: pulumi.decodeOptionalInput(
        map['allowCredentials'],
        pulumi.decodeBool,
      ),
      allowedHeaders: pulumi.decodeOptionalInput(
        map['allowedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedMethods: pulumi.decodeOptionalInput(
        map['allowedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAgeInSeconds: pulumi.decodeOptionalInput(
        map['maxAgeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
