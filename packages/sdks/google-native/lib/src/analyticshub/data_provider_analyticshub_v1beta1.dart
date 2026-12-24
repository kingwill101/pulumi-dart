// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains details of the data provider.
class const DataProviderAnalyticshubV1beta1({
  /// Optional. Name of the data provider.
  final pulumi.Input<String?>? name,

  /// Optional. Email or URL of the data provider. Max Length: 1000 bytes.
  final pulumi.Input<String?>? primaryContact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'primaryContact': ?primaryContact};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryContact: pulumi.decodeOptionalInput(
        map['primaryContact'],
        pulumi.decodeString,
      ),
    );
  }
}
