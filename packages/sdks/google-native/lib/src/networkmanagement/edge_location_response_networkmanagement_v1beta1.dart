// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Representation of a network edge location as per https://cloud.google.com/vpc/docs/edge-locations.
class const EdgeLocationResponseNetworkmanagementV1beta1({
  /// Name of the metropolitan area.
  required final pulumi.Input<String> metropolitanArea,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metropolitanArea': metropolitanArea};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metropolitanArea: pulumi.decodeInput(
        map['metropolitanArea'],
        pulumi.decodeString,
      ),
    );
  }
}
