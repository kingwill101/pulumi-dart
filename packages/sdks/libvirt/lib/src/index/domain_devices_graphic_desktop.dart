// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicDesktop({
  /// Sets the display option for the desktop graphics configuration.
  final pulumi.Input<String?>? display,

  /// Configures the fullscreen setting for the desktop graphics display.
  final pulumi.Input<String?>? fullScreen,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'display': ?display, 'fullScreen': ?fullScreen};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      display: pulumi.decodeOptionalInput(map['display'], pulumi.decodeString),
      fullScreen: pulumi.decodeOptionalInput(
        map['fullScreen'],
        pulumi.decodeString,
      ),
    );
  }
}
