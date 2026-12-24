// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainOsBios({
  /// Defines the timeout duration for rebooting the domain, controlling wait time before action is taken.
  final pulumi.Input<double?>? rebootTimeout,

  /// Configures whether the BIOS should use the serial console for output.
  final pulumi.Input<String?>? useSerial,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rebootTimeout': ?rebootTimeout,
      'useSerial': ?useSerial,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rebootTimeout: pulumi.decodeOptionalInput(
        map['rebootTimeout'],
        pulumi.decodeNumber,
      ),
      useSerial: pulumi.decodeOptionalInput(
        map['useSerial'],
        pulumi.decodeString,
      ),
    );
  }
}
