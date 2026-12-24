import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmFrontendsEventbusProtoSerializedObjectParameterResponse({
  required final pulumi.Input<String> objectValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectValue': objectValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectValue: pulumi.decodeInput(map['objectValue'], pulumi.decodeString),
    );
  }
}
