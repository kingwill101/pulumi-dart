// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFhirServiceCor({
  /// The set of headers to be allowed via CORS.
  required final pulumi.Input<List<String>> allowedHeaders,

  /// The methods to be allowed via CORS.
  required final pulumi.Input<List<String>> allowedMethods,

  /// The set of origins to be allowed via CORS.
  required final pulumi.Input<List<String>> allowedOrigins,

  /// Are credentials allowed via CORS?
  required final pulumi.Input<bool> credentialsAllowed,

  /// The max age to be allowed via CORS.
  required final pulumi.Input<int> maxAgeInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHeaders': allowedHeaders,
      'allowedMethods': allowedMethods,
      'allowedOrigins': allowedOrigins,
      'credentialsAllowed': credentialsAllowed,
      'maxAgeInSeconds': maxAgeInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedHeaders: pulumi.decodeInput(
        map['allowedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedMethods: pulumi.decodeInput(
        map['allowedMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOrigins: pulumi.decodeInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      credentialsAllowed: pulumi.decodeInput(
        map['credentialsAllowed'],
        pulumi.decodeBool,
      ),
      maxAgeInSeconds: pulumi.decodeInput(
        map['maxAgeInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
