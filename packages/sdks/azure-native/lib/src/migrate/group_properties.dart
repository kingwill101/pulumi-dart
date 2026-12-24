// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of group resource.
class const GroupProperties({
  /// The type of group.
  final pulumi.Input<String?>? groupType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupType': ?groupType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupType: pulumi.decodeOptionalInput(
        map['groupType'],
        pulumi.decodeString,
      ),
    );
  }
}
