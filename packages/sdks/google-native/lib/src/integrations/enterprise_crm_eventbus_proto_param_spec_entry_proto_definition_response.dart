// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmEventbusProtoParamSpecEntryProtoDefinitionResponse({
  /// The fully-qualified proto name. This message, for example, would be "enterprise.crm.eventbus.proto.ParamSpecEntry.ProtoDefinition".
  required final pulumi.Input<String> fullName,

  /// Path to the proto file that contains the message type's definition.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fullName': fullName, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullName: pulumi.decodeInput(map['fullName'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
