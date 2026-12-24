// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BlockchainNodesEthereumDetailsGethDetails({
  /// Blockchain garbage collection modes. Only applicable when NodeType is FULL or ARCHIVE.
  /// Possible values are: `FULL`, `ARCHIVE`.
  ///
  /// &lt;a name="nestedEthereumDetailsAdditionalEndpoints"&gt;&lt;/a&gt;The `additionalEndpoints` block contains:
  final pulumi.Input<String?>? garbageCollectionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'garbageCollectionMode': ?garbageCollectionMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      garbageCollectionMode: pulumi.decodeOptionalInput(
        map['garbageCollectionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
