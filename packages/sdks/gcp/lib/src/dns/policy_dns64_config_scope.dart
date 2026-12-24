// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyDns64ConfigScope({
  /// Controls whether DNS64 is enabled globally at the network level.
  final pulumi.Input<bool?>? allQueries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allQueries': ?allQueries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allQueries: pulumi.decodeOptionalInput(
        map['allQueries'],
        pulumi.decodeBool,
      ),
    );
  }
}
