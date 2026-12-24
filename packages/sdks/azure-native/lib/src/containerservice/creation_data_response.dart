// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data used when creating a target resource from a source resource.
class const CreationDataResponse({
  /// This is the ARM ID of the source object to be used to create the target object.
  final pulumi.Input<String?>? sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceResourceId': ?sourceResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
