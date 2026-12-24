// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A resource Api configuration for the Telephony channel
class const TelephonyChannelResourceApiConfigurationResponse({
  /// The cognitive service region.
  final pulumi.Input<String?>? cognitiveServiceRegion,

  /// The cognitive service resourceId.
  final pulumi.Input<String?>? cognitiveServiceResourceId,

  /// The cognitive service subscription key.
  final pulumi.Input<String?>? cognitiveServiceSubscriptionKey,

  /// The default locale.
  final pulumi.Input<String?>? defaultLocale,

  /// The id of config.
  final pulumi.Input<String?>? id,

  /// The provider name.
  final pulumi.Input<String?>? providerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cognitiveServiceRegion': ?cognitiveServiceRegion,
      'cognitiveServiceResourceId': ?cognitiveServiceResourceId,
      'cognitiveServiceSubscriptionKey': ?cognitiveServiceSubscriptionKey,
      'defaultLocale': ?defaultLocale,
      'id': ?id,
      'providerName': ?providerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cognitiveServiceRegion: pulumi.decodeOptionalInput(
        map['cognitiveServiceRegion'],
        pulumi.decodeString,
      ),
      cognitiveServiceResourceId: pulumi.decodeOptionalInput(
        map['cognitiveServiceResourceId'],
        pulumi.decodeString,
      ),
      cognitiveServiceSubscriptionKey: pulumi.decodeOptionalInput(
        map['cognitiveServiceSubscriptionKey'],
        pulumi.decodeString,
      ),
      defaultLocale: pulumi.decodeOptionalInput(
        map['defaultLocale'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
    );
  }
}
