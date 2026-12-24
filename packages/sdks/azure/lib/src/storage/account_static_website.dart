// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountStaticWebsite({
  /// The absolute path to a custom webpage that should be used when a request is made which does not correspond to an existing file.
  final pulumi.Input<String?>? error404Document,

  /// The webpage that Azure Storage serves for requests to the root of a website or any subfolder. For example, index.html. The value is case-sensitive.
  final pulumi.Input<String?>? indexDocument,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error404Document': ?error404Document,
      'indexDocument': ?indexDocument,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error404Document: pulumi.decodeOptionalInput(
        map['error404Document'],
        pulumi.decodeString,
      ),
      indexDocument: pulumi.decodeOptionalInput(
        map['indexDocument'],
        pulumi.decodeString,
      ),
    );
  }
}
