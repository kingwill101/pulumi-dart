// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountGeoLocation({
  required final pulumi.Input<int> failoverPriority,

  /// The ID of the virtual network subnet.
  required final pulumi.Input<String> id,

  /// The name of the Azure region hosting replicated data.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverPriority': failoverPriority,
      'id': id,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverPriority: pulumi.decodeInput(
        map['failoverPriority'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
