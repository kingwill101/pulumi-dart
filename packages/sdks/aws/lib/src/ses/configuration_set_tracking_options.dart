// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetTrackingOptions({
  /// Custom subdomain that is used to redirect email recipients to the Amazon SES event tracking domain.
  final pulumi.Input<String?>? customRedirectDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customRedirectDomain': ?customRedirectDomain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRedirectDomain: pulumi.decodeOptionalInput(
        map['customRedirectDomain'],
        pulumi.decodeString,
      ),
    );
  }
}
