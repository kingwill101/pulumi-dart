// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Partner region information for the failover group.
class const PartnerRegionInfo({
  /// Geo location of the partner managed instances.
  final pulumi.Input<String?>? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': ?location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
    );
  }
}
