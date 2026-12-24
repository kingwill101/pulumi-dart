// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data used when creating a disk or snapshot
class const CreationData({
  /// This enumerates the possible sources of a disk's creation
  required final pulumi.Input<dynamic> createOption,

  /// ARM ID of the source resource used for disk creation. Required when createOption is Copy
  final pulumi.Input<String?>? sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createOption': createOption,
      'sourceResourceId': ?sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createOption: pulumi.decodeInput(map['createOption'], (value) => value),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
