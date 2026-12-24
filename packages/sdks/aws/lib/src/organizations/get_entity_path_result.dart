// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEntityPath.
class const GetEntityPathResult({
  final String? entityId,

  /// Entity path.
  final String? entityPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entityId': ?entityId, 'entityPath': ?entityPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityId: pulumi.decodeOptional(map['entityId'], pulumi.decodeString),
      entityPath: pulumi.decodeOptional(map['entityPath'], pulumi.decodeString),
    );
  }
}
