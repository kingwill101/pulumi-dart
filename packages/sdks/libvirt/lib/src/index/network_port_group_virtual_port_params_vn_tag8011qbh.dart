// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkPortGroupVirtualPortParamsVnTag8011qbh({
  /// Specifies the profile ID for VNTag 8011QBH virtual port parameters.
  final pulumi.Input<String?>? profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profileId': ?profileId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
    );
  }
}
