// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mongo Connection
class const MongoConnectionInformation({
  /// ConnectionString to connect to Mongo.
  final pulumi.Input<String?>? connectionString,

  /// Host of mongo connection.
  final pulumi.Input<String?>? host,

  /// Password to connect to Mongo.
  final pulumi.Input<String?>? password,

  /// Port of mongo connection.
  final pulumi.Input<int?>? port,

  /// Whether to UseSsl or UseTls to connect to Mongo. Default is true.
  final pulumi.Input<bool?>? useSsl,

  /// User name to connect to Mongo.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'host': ?host,
      'password': ?password,
      'port': ?port,
      'useSsl': ?useSsl,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      useSsl: pulumi.decodeOptionalInput(map['useSsl'], pulumi.decodeBool),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
