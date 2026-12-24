// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The application client details to track the entity creating/updating the managed app resource.
class const ApplicationClientDetailsResponse({
  /// The client application Id.
  final pulumi.Input<String?>? applicationId,

  /// The client Oid.
  final pulumi.Input<String?>? oid,

  /// The client Puid
  final pulumi.Input<String?>? puid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'oid': ?oid,
      'puid': ?puid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      oid: pulumi.decodeOptionalInput(map['oid'], pulumi.decodeString),
      puid: pulumi.decodeOptionalInput(map['puid'], pulumi.decodeString),
    );
  }
}
