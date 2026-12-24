// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Wiki documentation details.
class const WikiDocumentationContractResponse({
  /// Documentation Identifier
  final pulumi.Input<String?>? documentationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'documentationId': ?documentationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentationId: pulumi.decodeOptionalInput(
        map['documentationId'],
        pulumi.decodeString,
      ),
    );
  }
}
