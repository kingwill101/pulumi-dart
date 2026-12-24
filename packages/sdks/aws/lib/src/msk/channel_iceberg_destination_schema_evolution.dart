// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelIcebergDestinationSchemaEvolution({
  /// Whether to allow MSK to evolve the destination table's schema.
  final pulumi.Input<bool?>? enableSchemaEvolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableSchemaEvolution': ?enableSchemaEvolution};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSchemaEvolution: pulumi.decodeOptionalInput(
        map['enableSchemaEvolution'],
        pulumi.decodeBool,
      ),
    );
  }
}
