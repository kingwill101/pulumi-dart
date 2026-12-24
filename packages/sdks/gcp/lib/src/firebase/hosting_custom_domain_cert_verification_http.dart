// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HostingCustomDomainCertVerificationHttp({
  /// A text string to serve at the path.
  final pulumi.Input<String?>? desired,

  /// Whether Hosting was able to find the required file contents on the
  /// specified path during its last check.
  final pulumi.Input<String?>? discovered,

  /// (Output)
  /// The last time Hosting systems checked for the file contents.
  final pulumi.Input<String?>? lastCheckTime,

  /// The path to the file.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desired': ?desired,
      'discovered': ?discovered,
      'lastCheckTime': ?lastCheckTime,
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desired: pulumi.decodeOptionalInput(map['desired'], pulumi.decodeString),
      discovered: pulumi.decodeOptionalInput(
        map['discovered'],
        pulumi.decodeString,
      ),
      lastCheckTime: pulumi.decodeOptionalInput(
        map['lastCheckTime'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
