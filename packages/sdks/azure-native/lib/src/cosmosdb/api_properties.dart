// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiProperties({
  /// Describes the version of the MongoDB account.
  final pulumi.Input<dynamic>? serverVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serverVersion': ?serverVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        (value) => value,
      ),
    );
  }
}
