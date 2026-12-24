// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionCustomErrorResponse({
  /// Minimum amount of time that you want CloudFront to cache the HTTP status code specified in ErrorCode.
  final pulumi.Input<int?>? errorCachingMinTtl,

  /// HTTP status code for which you want to specify a custom error page and/or a caching duration.
  required final pulumi.Input<int> errorCode,

  /// HTTP status code that you want CloudFront to return to the viewer along with the custom error page. Both `responseCode` and `responsePagePath` must be specified or both must be omitted.
  final pulumi.Input<String?>? responseCode,

  /// Path to the custom error page that you want CloudFront to return to a viewer when your origin returns the HTTP status code specified by ErrorCode. Both `responseCode` and `responsePagePath` must be specified or both must be omitted.
  final pulumi.Input<String?>? responsePagePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCachingMinTtl': ?errorCachingMinTtl,
      'errorCode': errorCode,
      'responseCode': ?responseCode,
      'responsePagePath': ?responsePagePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCachingMinTtl: pulumi.decodeOptionalInput(
        map['errorCachingMinTtl'],
        pulumi.decodeInt,
      ),
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeInt),
      responseCode: pulumi.decodeOptionalInput(
        map['responseCode'],
        pulumi.decodeString,
      ),
      responsePagePath: pulumi.decodeOptionalInput(
        map['responsePagePath'],
        pulumi.decodeString,
      ),
    );
  }
}
