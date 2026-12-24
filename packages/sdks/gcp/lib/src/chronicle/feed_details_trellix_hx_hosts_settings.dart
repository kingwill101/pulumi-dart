// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_trellix_hx_hosts_settings_authentication.dart';

class const FeedDetailsTrellixHxHostsSettings({
  /// TrellixStarXAuthentication contains a oneof with all of the authentication
  /// types supported by Trellix *X devices.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsTrellixHxHostsSettingsAuthentication?>?
  authentication,

  /// Trellix HX Device URL.
  /// This must be a valid URL with an http or https scheme. It has no default.
  /// Usually a device URL is in the form of either:
  /// https://xxx.trellix.com/hx/id//
  /// - or -
  /// https://htapdeviceproxy.md.mandiant.net/dphb/hx//
  required final pulumi.Input<String> endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsTrellixHxHostsSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': endpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsTrellixHxHostsSettingsAuthentication.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
    );
  }
}
