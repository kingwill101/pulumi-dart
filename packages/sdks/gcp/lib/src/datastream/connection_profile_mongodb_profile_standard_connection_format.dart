// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileMongodbProfileStandardConnectionFormat({
  /// Specifies whether the client connects directly to the
  /// host[:port] in the connection URI.
  final pulumi.Input<bool?>? directConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'directConnection': ?directConnection};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directConnection: pulumi.decodeOptionalInput(
        map['directConnection'],
        pulumi.decodeBool,
      ),
    );
  }
}
