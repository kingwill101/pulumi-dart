// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The quota properties for the cluster.
class const QuotaInfoResponse({
  /// The cores used by the cluster.
  final pulumi.Input<int?>? coresUsed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'coresUsed': ?coresUsed};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coresUsed: pulumi.decodeOptionalInput(map['coresUsed'], pulumi.decodeInt),
    );
  }
}
