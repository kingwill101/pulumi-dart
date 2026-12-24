// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImportCollectorProperties({
  final pulumi.Input<String?>? discoverySiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'discoverySiteId': ?discoverySiteId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoverySiteId: pulumi.decodeOptionalInput(
        map['discoverySiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
