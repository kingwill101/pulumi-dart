// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFlagshipFlagFilter({
  /// Max items to return (1–200).
  final pulumi.Input<int?>? limit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'limit': ?limit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
    );
  }
}
