// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesTags({
  /// (Optional)
  final pulumi.Input<List<String>?>? items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'items': ?items};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
