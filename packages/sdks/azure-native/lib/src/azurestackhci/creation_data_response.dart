// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data used when creating a disk or snapshot
class const CreationDataResponse({
  /// This enumerates the possible sources of a disk's creation
  required final pulumi.Input<String> createOption,

  /// ARM ID of the source resource used for disk creation. Required when createOption is Copy
  final pulumi.Input<String?>? sourceResourceId,

  /// Unique ID of the source resource used for disk creation. Read-only and not required for disk creation.
  required final pulumi.Input<String> sourceUniqueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createOption': createOption,
      'sourceResourceId': ?sourceResourceId,
      'sourceUniqueId': sourceUniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createOption: pulumi.decodeInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      sourceUniqueId: pulumi.decodeInput(
        map['sourceUniqueId'],
        pulumi.decodeString,
      ),
    );
  }
}
