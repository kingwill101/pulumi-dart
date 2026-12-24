// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_trellix_hx_hosts_settings_authentication_msso.dart';
import 'feed_details_trellix_hx_hosts_settings_authentication_trellix_iam.dart';

class const FeedDetailsTrellixHxHostsSettingsAuthentication({
  /// Info for MssoAuthentication using a username, password, and login api
  /// endpoint.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsTrellixHxHostsSettingsAuthenticationMsso?>?
  msso,

  /// Settings for TrellixIAMAuthentication.
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsTrellixHxHostsSettingsAuthenticationTrellixIam?
  >?
  trellixIam,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'msso':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsTrellixHxHostsSettingsAuthenticationMsso,
            Map<String, dynamic>
          >(msso, (value) => value.toMap()),
      'trellixIam':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsTrellixHxHostsSettingsAuthenticationTrellixIam,
            Map<String, dynamic>
          >(trellixIam, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      msso: pulumi.decodeOptionalObjectInput(
        map['msso'],
        FeedDetailsTrellixHxHostsSettingsAuthenticationMsso.fromMap,
      ),
      trellixIam: pulumi.decodeOptionalObjectInput(
        map['trellixIam'],
        FeedDetailsTrellixHxHostsSettingsAuthenticationTrellixIam.fromMap,
      ),
    );
  }
}
