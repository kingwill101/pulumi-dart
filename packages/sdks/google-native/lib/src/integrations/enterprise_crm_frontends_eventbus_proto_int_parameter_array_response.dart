import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmFrontendsEventbusProtoIntParameterArrayResponse({
  required final pulumi.Input<List<String>> intValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'intValues': intValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intValues: pulumi.decodeInput(
        map['intValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
