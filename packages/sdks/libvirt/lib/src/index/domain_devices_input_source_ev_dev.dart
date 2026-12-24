// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInputSourceEvDev({
  /// Specifies the device file for the event device source.
  required final pulumi.Input<String> dev,

  /// Controls whether the input device source should grab input focus.
  final pulumi.Input<String?>? grab,

  /// Configures grab toggle settings for the event device source.
  final pulumi.Input<String?>? grabToggle,

  /// Sets repeat settings for events from the input device source.
  final pulumi.Input<String?>? repeat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dev': dev,
      'grab': ?grab,
      'grabToggle': ?grabToggle,
      'repeat': ?repeat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dev: pulumi.decodeInput(map['dev'], pulumi.decodeString),
      grab: pulumi.decodeOptionalInput(map['grab'], pulumi.decodeString),
      grabToggle: pulumi.decodeOptionalInput(
        map['grabToggle'],
        pulumi.decodeString,
      ),
      repeat: pulumi.decodeOptionalInput(map['repeat'], pulumi.decodeString),
    );
  }
}
