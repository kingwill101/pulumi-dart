// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the action responsible for deleting the document.
class const GoogleCloudContentwarehouseV1DeleteDocumentActionResponse({
  /// Boolean field to select between hard vs soft delete options. Set 'true' for 'hard delete' and 'false' for 'soft delete'.
  required final pulumi.Input<bool> enableHardDelete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableHardDelete': enableHardDelete};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHardDelete: pulumi.decodeInput(
        map['enableHardDelete'],
        pulumi.decodeBool,
      ),
    );
  }
}
