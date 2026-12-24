// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GremlinGraphUniqueKey({
  /// A list of paths to use for this unique key. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> paths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'paths': paths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
