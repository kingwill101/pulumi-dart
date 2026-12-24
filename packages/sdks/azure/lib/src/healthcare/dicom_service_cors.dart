// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DicomServiceCors({
  /// Whether to allow credentials in CORS. Defaults to `false`.
  final pulumi.Input<bool?>? allowCredentials,

  /// A list of allowed headers for CORS.
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// A list of allowed methods for CORS.
  final pulumi.Input<List<String>?>? allowedMethods,

  /// A list of allowed origins for CORS.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// The maximum age in seconds for the CORS configuration (must be between 0 and 99998 inclusive).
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
