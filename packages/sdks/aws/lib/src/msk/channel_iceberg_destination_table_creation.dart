// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelIcebergDestinationTableCreation({
  /// Whether MSK creates the destination table on the customer's behalf.
  final pulumi.Input<bool?>? enableTableCreation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableTableCreation': ?enableTableCreation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableTableCreation: pulumi.decodeOptionalInput(
        map['enableTableCreation'],
        pulumi.decodeBool,
      ),
    );
  }
}
