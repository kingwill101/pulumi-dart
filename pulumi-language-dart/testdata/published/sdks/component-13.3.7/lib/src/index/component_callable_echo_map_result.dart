// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by ComponentCallable.echoMap.
class const ComponentCallableEchoMapResult({
  required final Map<String, String> stringMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringMap': stringMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stringMap: pulumi.decodeMap(map['stringMap'], pulumi.decodeString),
    );
  }
}
