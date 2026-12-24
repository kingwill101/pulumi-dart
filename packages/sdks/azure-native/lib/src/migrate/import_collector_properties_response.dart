// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImportCollectorPropertiesResponse({
  required final pulumi.Input<String> createdTimestamp,
  final pulumi.Input<String?>? discoverySiteId,
  required final pulumi.Input<String> updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTimestamp': createdTimestamp,
      'discoverySiteId': ?discoverySiteId,
      'updatedTimestamp': updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTimestamp: pulumi.decodeInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      discoverySiteId: pulumi.decodeOptionalInput(
        map['discoverySiteId'],
        pulumi.decodeString,
      ),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
