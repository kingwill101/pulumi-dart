// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ParserChangelogEntry({
  /// (Output)
  /// The changelog message.
  final pulumi.Input<String?>? changeMessage,

  /// (Output)
  /// Time at which changelog was created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// Flag whether the entry is added or deleted.
  /// This will be true in case of rollback and false in case of upgrade.
  final pulumi.Input<bool?>? deleted,

  /// (Output)
  /// The parser version for which the changelog is created.
  final pulumi.Input<String?>? parserVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeMessage': ?changeMessage,
      'createTime': ?createTime,
      'deleted': ?deleted,
      'parserVersion': ?parserVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeMessage: pulumi.decodeOptionalInput(
        map['changeMessage'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deleted: pulumi.decodeOptionalInput(map['deleted'], pulumi.decodeBool),
      parserVersion: pulumi.decodeOptionalInput(
        map['parserVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
