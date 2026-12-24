// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Jupyter kernel configuration.
class const JupyterKernelConfigResponse({
  /// Argument to the the runtime
  final pulumi.Input<List<String>?>? argv,

  /// Display name of the kernel
  final pulumi.Input<String?>? displayName,

  /// Language of the kernel [Example value: python]
  final pulumi.Input<String?>? language,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argv': ?argv,
      'displayName': ?displayName,
      'language': ?language,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argv: pulumi.decodeOptionalInput(
        map['argv'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
    );
  }
}
