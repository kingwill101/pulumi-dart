// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Table view specification.
class const GoogleCloudDatacatalogV1beta1ViewSpecResponse({
  /// The query that defines the table view.
  required final pulumi.Input<String> viewQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'viewQuery': viewQuery};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      viewQuery: pulumi.decodeInput(map['viewQuery'], pulumi.decodeString),
    );
  }
}
