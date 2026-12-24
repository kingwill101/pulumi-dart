// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to Database Resource
class const DatabaseProfileResponse({
  /// Resource Id of Cosmos Resource
  required final pulumi.Input<String> cosmosId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cosmosId': cosmosId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cosmosId: pulumi.decodeInput(map['cosmosId'], pulumi.decodeString),
    );
  }
}
