// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateLinkAssociationProperties({
  /// The rmpl Resource ID.
  final pulumi.Input<String?>? privateLink,
  final pulumi.Input<dynamic>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateLink': ?privateLink,
      'publicNetworkAccess': ?publicNetworkAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateLink: pulumi.decodeOptionalInput(
        map['privateLink'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
    );
  }
}
