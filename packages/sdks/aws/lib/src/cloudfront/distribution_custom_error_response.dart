// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionCustomErrorResponse({
  /// Minimum amount of time you want HTTP error codes to stay in CloudFront caches before CloudFront queries your origin to see whether the object has been updated.
  final pulumi.Input<int?>? errorCachingMinTtl,

  /// 4xx or 5xx HTTP status code that you want to customize.
  required final pulumi.Input<int> errorCode,

  /// HTTP status code that you want CloudFront to return with the custom error page to the viewer.
  final pulumi.Input<int?>? responseCode,

  /// Path of the custom error page (for example, `/custom_404.html`).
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
        pulumi.decodeInt,
      ),
      responsePagePath: pulumi.decodeOptionalInput(
        map['responsePagePath'],
        pulumi.decodeString,
      ),
    );
  }
}
