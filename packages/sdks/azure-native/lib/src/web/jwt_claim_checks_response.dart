// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the checks that should be made while validating the JWT Claims.
class const JwtClaimChecksResponse({
  /// The list of the allowed client applications.
  final pulumi.Input<List<String>?>? allowedClientApplications,

  /// The list of the allowed groups.
  final pulumi.Input<List<String>?>? allowedGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedClientApplications': ?allowedClientApplications,
      'allowedGroups': ?allowedGroups,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedClientApplications: pulumi.decodeOptionalInput(
        map['allowedClientApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedGroups: pulumi.decodeOptionalInput(
        map['allowedGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
