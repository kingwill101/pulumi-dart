// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ARG query and other details to create workloads within a wave.
class const ArgResponse({
  /// The query to create workloads within the wave.
  required final pulumi.Input<String> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'query': query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(query: pulumi.decodeInput(map['query'], pulumi.decodeString));
  }
}
