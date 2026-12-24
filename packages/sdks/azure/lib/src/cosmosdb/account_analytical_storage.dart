// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountAnalyticalStorage({
  /// The schema type of the Analytical Storage for this Cosmos DB account. Possible values are `FullFidelity` and `WellDefined`.
  required final pulumi.Input<String> schemaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schemaType': schemaType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaType: pulumi.decodeInput(map['schemaType'], pulumi.decodeString),
    );
  }
}
