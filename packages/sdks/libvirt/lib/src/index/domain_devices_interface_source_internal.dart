import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceInternal({
  /// Sets the name of the internal network interface.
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
