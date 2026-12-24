// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackStorageConnector({
  /// Type of storage connector. Valid values are `HOMEFOLDERS`, `GOOGLE_DRIVE`, or `ONE_DRIVE`.
  required final pulumi.Input<String> connectorType,

  /// Names of the domains for the account.
  final pulumi.Input<List<String>?>? domains,

  /// ARN of the storage connector.
  final pulumi.Input<String?>? resourceIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorType': connectorType,
      'domains': ?domains,
      'resourceIdentifier': ?resourceIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorType: pulumi.decodeInput(
        map['connectorType'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceIdentifier: pulumi.decodeOptionalInput(
        map['resourceIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
