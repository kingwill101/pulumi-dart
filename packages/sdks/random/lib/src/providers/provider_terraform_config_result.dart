// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by Provider.terraformConfig.
class const ProviderTerraformConfigResult({
  required final Map<String, dynamic> result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'result': result};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(result: pulumi.decodeMap(map['result'], (value) => value));
  }
}
