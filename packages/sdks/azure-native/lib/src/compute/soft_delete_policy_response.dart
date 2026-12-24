// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information about the soft deletion policy of the gallery.
class const SoftDeletePolicyResponse({
  /// Enables soft-deletion for resources in this gallery, allowing them to be recovered within retention time.
  final pulumi.Input<bool?>? isSoftDeleteEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isSoftDeleteEnabled': ?isSoftDeleteEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isSoftDeleteEnabled: pulumi.decodeOptionalInput(
        map['isSoftDeleteEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
