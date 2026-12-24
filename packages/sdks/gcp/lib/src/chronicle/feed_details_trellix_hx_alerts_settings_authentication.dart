// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_trellix_hx_alerts_settings_authentication_msso.dart';
import 'feed_details_trellix_hx_alerts_settings_authentication_trellix_iam.dart';

class const FeedDetailsTrellixHxAlertsSettingsAuthentication({
  /// Info for MssoAuthentication using a username, password, and login api
  /// endpoint.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsTrellixHxAlertsSettingsAuthenticationMsso?>?
  msso,

  /// Settings for TrellixIAMAuthentication.
  /// Structure is documented below.
  final pulumi.Input<
    FeedDetailsTrellixHxAlertsSettingsAuthenticationTrellixIam?
  >?
  trellixIam,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'msso':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsTrellixHxAlertsSettingsAuthenticationMsso,
            Map<String, dynamic>
          >(msso, (value) => value.toMap()),
      'trellixIam':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsTrellixHxAlertsSettingsAuthenticationTrellixIam,
            Map<String, dynamic>
          >(trellixIam, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      msso: pulumi.decodeOptionalObjectInput(
        map['msso'],
        FeedDetailsTrellixHxAlertsSettingsAuthenticationMsso.fromMap,
      ),
      trellixIam: pulumi.decodeOptionalObjectInput(
        map['trellixIam'],
        FeedDetailsTrellixHxAlertsSettingsAuthenticationTrellixIam.fromMap,
      ),
    );
  }
}
