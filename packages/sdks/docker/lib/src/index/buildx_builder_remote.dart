// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BuildxBuilderRemote({
  /// Absolute path to the TLS certificate authority used for validation.
  final pulumi.Input<String?>? cacert,

  /// Absolute path to the TLS client certificate to present to buildkitd.
  final pulumi.Input<String?>? cert,

  /// Automatically load images to the Docker Engine image store. Defaults to `false`
  final pulumi.Input<bool?>? defaultLoad,

  /// Sets the TLS client key.
  final pulumi.Input<String?>? key,

  /// TLS server name used in requests.
  final pulumi.Input<String?>? servername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacert': ?cacert,
      'cert': ?cert,
      'defaultLoad': ?defaultLoad,
      'key': ?key,
      'servername': ?servername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacert: pulumi.decodeOptionalInput(map['cacert'], pulumi.decodeString),
      cert: pulumi.decodeOptionalInput(map['cert'], pulumi.decodeString),
      defaultLoad: pulumi.decodeOptionalInput(
        map['defaultLoad'],
        pulumi.decodeBool,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      servername: pulumi.decodeOptionalInput(
        map['servername'],
        pulumi.decodeString,
      ),
    );
  }
}
