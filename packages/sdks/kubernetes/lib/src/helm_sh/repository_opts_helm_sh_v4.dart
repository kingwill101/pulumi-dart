// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification defining the Helm chart repository to use.
class const RepositoryOptsHelmShV4({
  /// The Repository's CA File
  final pulumi.Input<dynamic>? caFile,

  /// The repository's cert file
  final pulumi.Input<dynamic>? certFile,

  /// The repository's cert key file
  final pulumi.Input<dynamic>? keyFile,

  /// Password for HTTP basic authentication
  final pulumi.Input<String?>? password,

  /// Repository where to locate the requested chart. If it's a URL the chart is installed without installing the repository.
  final pulumi.Input<String?>? repo,

  /// Username for HTTP basic authentication
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caFile': ?caFile,
      'certFile': ?certFile,
      'keyFile': ?keyFile,
      'password': ?password,
      'repo': ?repo,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caFile: pulumi.decodeOptionalInput(map['caFile'], (value) => value),
      certFile: pulumi.decodeOptionalInput(map['certFile'], (value) => value),
      keyFile: pulumi.decodeOptionalInput(map['keyFile'], (value) => value),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      repo: pulumi.decodeOptionalInput(map['repo'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
