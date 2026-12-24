// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Customer provides the stand-by agent scheme.
class const ManualResourcePredictionsProfileResponse({
  /// Determines how the stand-by scheme should be provided.
  /// Expected value is 'Manual'.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(kind: pulumi.decodeInput(map['kind'], pulumi.decodeString));
  }
}
