import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmFrontendsEventbusProtoStringParameterArray({
  final pulumi.Input<List<String>?>? stringValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'stringValues': ?stringValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stringValues: pulumi.decodeOptionalInput(
        map['stringValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
