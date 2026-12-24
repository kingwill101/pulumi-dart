// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingDataProvider({
  /// Name of the data provider.
  required final pulumi.Input<String> name,

  /// Email or URL of the data provider.
  final pulumi.Input<String?>? primaryContact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'primaryContact': ?primaryContact};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primaryContact: pulumi.decodeOptionalInput(
        map['primaryContact'],
        pulumi.decodeString,
      ),
    );
  }
}
