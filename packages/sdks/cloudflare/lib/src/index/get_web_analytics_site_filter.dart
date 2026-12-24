// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWebAnalyticsSiteFilter({
  /// The property used to sort the list of results.
  /// Available values: "host", "created".
  final pulumi.Input<String?>? orderBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'orderBy': ?orderBy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
    );
  }
}
