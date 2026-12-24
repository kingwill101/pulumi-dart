// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by Resource.call.
class const ResourceCallIndexMineResult({
  required final double output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'output': output,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      output: pulumi.decodeNumber(map['output']),
    );
  }
}
