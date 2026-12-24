// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The bucket's website configuration, controlling how the service behaves when accessing bucket contents as a web site. See the Static Website Examples for more information.
class const BucketWebsiteResponse({
  /// If the requested object path is missing, the service will ensure the path has a trailing '/', append this suffix, and attempt to retrieve the resulting object. This allows the creation of index.html objects to represent directory pages.
  required final pulumi.Input<String> mainPageSuffix,

  /// If the requested object path is missing, and any mainPageSuffix object is missing, if applicable, the service will return the named object from this bucket as the content for a 404 Not Found result.
  required final pulumi.Input<String> notFoundPage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mainPageSuffix': mainPageSuffix,
      'notFoundPage': notFoundPage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mainPageSuffix: pulumi.decodeInput(
        map['mainPageSuffix'],
        pulumi.decodeString,
      ),
      notFoundPage: pulumi.decodeInput(
        map['notFoundPage'],
        pulumi.decodeString,
      ),
    );
  }
}
