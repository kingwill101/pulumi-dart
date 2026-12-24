// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoscaleSettingNotificationWebhook({
  /// A map of settings.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The HTTPS URI which should receive scale notifications.
  required final pulumi.Input<String> serviceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': ?properties,
      'serviceUri': serviceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceUri: pulumi.decodeInput(map['serviceUri'], pulumi.decodeString),
    );
  }
}
