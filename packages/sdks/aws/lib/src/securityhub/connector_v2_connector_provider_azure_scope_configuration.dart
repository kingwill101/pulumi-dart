// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorV2ConnectorProviderAzureScopeConfiguration({
  /// Type of scope. Valid values are `TENANT` and `SUBSCRIPTION`.
  required final pulumi.Input<String> scopeType,

  /// Set of scope values, such as Azure subscription IDs, when `scopeType` is `SUBSCRIPTION`.
  final pulumi.Input<List<String>?>? scopeValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scopeType': scopeType,
      'scopeValues': ?scopeValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scopeType: pulumi.decodeInput(map['scopeType'], pulumi.decodeString),
      scopeValues: pulumi.decodeOptionalInput(
        map['scopeValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
