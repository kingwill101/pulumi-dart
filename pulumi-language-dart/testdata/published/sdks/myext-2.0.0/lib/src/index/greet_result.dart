// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by greet.
class const GreetResult({
  final String? greeting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'greeting': ?greeting,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      greeting: pulumi.decodeOptional(map['greeting'], pulumi.decodeString),
    );
  }
}
