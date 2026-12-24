// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A status to accept. Either a status code class like "2xx", or an integer status code like "200".
class const ResponseStatusCodeResponse({
  /// A class of status codes to accept.
  required final pulumi.Input<String> statusClass,

  /// A status code to accept.
  required final pulumi.Input<int> statusValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statusClass': statusClass,
      'statusValue': statusValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusClass: pulumi.decodeInput(map['statusClass'], pulumi.decodeString),
      statusValue: pulumi.decodeInput(map['statusValue'], pulumi.decodeInt),
    );
  }
}
