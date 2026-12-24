// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Management resource preference to link device.
class const ManagementResourcePreferencesResponse({
  /// Customer preferred Management resource ARM ID.
  final pulumi.Input<String?>? preferredManagementResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preferredManagementResourceId': ?preferredManagementResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredManagementResourceId: pulumi.decodeOptionalInput(
        map['preferredManagementResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
