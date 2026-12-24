// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntryBigqueryTableSpecViewSpec({
  /// (Output)
  /// The query that defines the table view.
  final pulumi.Input<String?>? viewQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'viewQuery': ?viewQuery};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      viewQuery: pulumi.decodeOptionalInput(
        map['viewQuery'],
        pulumi.decodeString,
      ),
    );
  }
}
