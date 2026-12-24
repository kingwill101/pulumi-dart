// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmFrontendsEventbusProtoSerializedObjectParameter({
  final pulumi.Input<String?>? objectValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectValue': ?objectValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectValue: pulumi.decodeOptionalInput(
        map['objectValue'],
        pulumi.decodeString,
      ),
    );
  }
}
