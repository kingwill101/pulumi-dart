import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesSerialTargetModel({
  /// Specifies the name attribute for the model of the target serial device.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
