// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SourceApiAssociationSourceApiAssociationConfig({
  /// Merge type. Valid values: `MANUAL_MERGE`, `AUTO_MERGE`
  required final pulumi.Input<String> mergeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mergeType': mergeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mergeType: pulumi.decodeInput(map['mergeType'], pulumi.decodeString),
    );
  }
}
