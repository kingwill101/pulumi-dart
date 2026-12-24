// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudConnectorRulesParameters({
  /// Host to perform Cloud Connection to
  required final pulumi.Input<String> host,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': host};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(host: pulumi.decodeInput(map['host'], pulumi.decodeString));
  }
}
