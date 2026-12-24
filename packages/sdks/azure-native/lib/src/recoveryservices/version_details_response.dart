// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Version related details.
class const VersionDetailsResponse({
  /// Version expiry date.
  final pulumi.Input<String?>? expiryDate,

  /// A value indicating whether security update required.
  final pulumi.Input<String?>? status,

  /// The agent version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiryDate': ?expiryDate,
      'status': ?status,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiryDate: pulumi.decodeOptionalInput(
        map['expiryDate'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
