// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of CorsRule
class const CorsRuleResponse({
  /// Headers that are specified in the ``Access-Control-Request-Headers`` header. These headers are allowed in a preflight OPTIONS request. In response to any preflight OPTIONS request, Amazon S3 returns any requested headers that are allowed.
  final pulumi.Input<List<String>?>? allowedHeaders,

  /// An HTTP method that you allow the origin to run.  *Allowed values*: ``GET`` | ``PUT`` | ``HEAD`` | ``POST`` | ``DELETE``
  final pulumi.Input<List<String>?>? allowedMethods,

  /// One or more origins you want customers to be able to access the bucket from.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// One or more headers in the response that you want customers to be able to access from their applications (for example, from a JavaScript ``XMLHttpRequest`` object).
  final pulumi.Input<List<String>?>? exposedHeaders,

  /// A unique identifier for this rule. The value must be no more than 255 characters.
  final pulumi.Input<String?>? id,

  /// The time in seconds that your browser is to cache the preflight response for the specified resource.
  final pulumi.Input<int?>? maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHeaders': ?allowedHeaders,
      'allowedMethods': ?allowedMethods,
      'allowedOrigins': ?allowedOrigins,
      'exposedHeaders': ?exposedHeaders,
      'id': ?id,
      'maxAge': ?maxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      exposedHeaders: pulumi.decodeOptionalInput(
        map['exposedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeInt),
    );
  }
}
