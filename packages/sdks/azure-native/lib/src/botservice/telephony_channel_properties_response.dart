// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telephony_channel_resource_api_configuration_response.dart';
import 'telephony_phone_numbers_response.dart';

/// The parameters to provide for the Direct Line channel.
class const TelephonyChannelPropertiesResponse({
  /// The list of Telephony api configuration
  final pulumi.Input<List<TelephonyChannelResourceApiConfigurationResponse>?>?
  apiConfigurations,

  /// The extensionKey2
  final pulumi.Input<String?>? cognitiveServiceRegion,

  /// The extensionKey1
  final pulumi.Input<String?>? cognitiveServiceSubscriptionKey,

  /// The default locale of the channel
  final pulumi.Input<String?>? defaultLocale,

  /// Whether the channel is enabled
  final pulumi.Input<bool?>? isEnabled,

  /// The list of Telephony phone numbers
  final pulumi.Input<List<TelephonyPhoneNumbersResponse>?>? phoneNumbers,

  /// The premium SKU applied to the channel
  final pulumi.Input<String?>? premiumSKU,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TelephonyChannelResourceApiConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            apiConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  TelephonyChannelResourceApiConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cognitiveServiceRegion': ?cognitiveServiceRegion,
      'cognitiveServiceSubscriptionKey': ?cognitiveServiceSubscriptionKey,
      'defaultLocale': ?defaultLocale,
      'isEnabled': ?isEnabled,
      'phoneNumbers':
          ?pulumi.Input.mapOptionalInputValue<
            List<TelephonyPhoneNumbersResponse>,
            List<Map<String, dynamic>>
          >(
            phoneNumbers,
            (value) =>
                pulumi.Input.encodeList<
                  TelephonyPhoneNumbersResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'premiumSKU': ?premiumSKU,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiConfigurations: pulumi.decodeOptionalInput(
        map['apiConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          TelephonyChannelResourceApiConfigurationResponse.fromMap,
        ),
      ),
      cognitiveServiceRegion: pulumi.decodeOptionalInput(
        map['cognitiveServiceRegion'],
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
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      phoneNumbers: pulumi.decodeOptionalInput(
        map['phoneNumbers'],
        (value) => pulumi.decodeObjectList(
          value,
          TelephonyPhoneNumbersResponse.fromMap,
        ),
      ),
      premiumSKU: pulumi.decodeOptionalInput(
        map['premiumSKU'],
        pulumi.decodeString,
      ),
    );
  }
}
