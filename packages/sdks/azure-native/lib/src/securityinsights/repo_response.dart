// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a repository.
class const RepoResponse({
  /// Array of branches.
  final pulumi.Input<List<String>?>? branches,

  /// The name of the repository.
  final pulumi.Input<String?>? fullName,

  /// The installation id of the repository.
  final pulumi.Input<double?>? installationId,

  /// The url to access the repository.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branches': ?branches,
      'fullName': ?fullName,
      'installationId': ?installationId,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branches: pulumi.decodeOptionalInput(
        map['branches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fullName: pulumi.decodeOptionalInput(
        map['fullName'],
        pulumi.decodeString,
      ),
      installationId: pulumi.decodeOptionalInput(
        map['installationId'],
        pulumi.decodeNumber,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
