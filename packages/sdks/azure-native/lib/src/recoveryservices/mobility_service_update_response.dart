// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Mobility Service update details.
class const MobilityServiceUpdateResponse({
  /// The OS type.
  final pulumi.Input<String?>? osType,

  /// The reboot status of the update - whether it is required or not.
  final pulumi.Input<String?>? rebootStatus,

  /// The version of the latest update.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osType': ?osType,
      'rebootStatus': ?rebootStatus,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      rebootStatus: pulumi.decodeOptionalInput(
        map['rebootStatus'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
