// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolDestroy({
  /// Experimental: whether to run StoragePoolDelete on destroy. If unset, provider default behavior applies. Subject to change.
  final pulumi.Input<bool?>? delete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'delete': ?delete};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delete: pulumi.decodeOptionalInput(map['delete'], pulumi.decodeBool),
    );
  }
}
