// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChangeStreamCollectionGroupScope({
  /// The ID of the collection group to track.
  required final pulumi.Input<String> collectionGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'collectionGroupId': collectionGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionGroupId: pulumi.decodeInput(
        map['collectionGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
