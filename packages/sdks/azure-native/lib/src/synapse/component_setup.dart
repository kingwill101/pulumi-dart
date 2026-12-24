// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secure_string.dart';

/// The custom setup of installing 3rd party components.
class const ComponentSetup({
  /// The name of the 3rd party component.
  required final pulumi.Input<String> componentName,

  /// The license key to activate the component.
  final pulumi.Input<SecureString?>? licenseKey,

  /// The type of custom setup.
  /// Expected value is 'ComponentSetup'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': componentName,
      'licenseKey':
          ?pulumi.Input.mapOptionalInputValue<
            SecureString,
            Map<String, dynamic>
          >(licenseKey, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      licenseKey: pulumi.decodeOptionalObjectInput(
        map['licenseKey'],
        SecureString.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
