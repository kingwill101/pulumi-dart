// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Generates version number that will be latest based on existing version numbers.
class DistributeVersionerLatestResponse {
  /// Major version for the generated version number. Determine what is "latest" based on versions with this value as the major version. -1 is equivalent to leaving it unset.
  final pulumi.Input<int?>? major;

  /// Version numbering scheme to be used.
  /// Expected value is 'Latest'.
  final pulumi.Input<String> scheme;

  /// Creates a new [DistributeVersionerLatestResponse].
  /// [major] Major version for the generated version number. Determine what is "latest" based on versions with this value as the major version. -1 is equivalent to leaving it unset.
  /// [scheme] Version numbering scheme to be used.
  new({pulumi.Input<int?>? major, required this.scheme})
    : major = major ?? pulumi.Input.fromValue(-1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'major': ?major, 'scheme': scheme};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      major: pulumi.decodeOptionalInput(map['major'], pulumi.decodeInt),
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
    );
  }
}
