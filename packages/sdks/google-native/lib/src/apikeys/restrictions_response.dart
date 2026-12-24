// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_key_restrictions_response.dart';
import 'api_target_response.dart';
import 'browser_key_restrictions_response.dart';
import 'ios_key_restrictions_response.dart';
import 'server_key_restrictions_response.dart';

/// Describes the restrictions on the key.
class const RestrictionsResponse({
  /// The Android apps that are allowed to use the key.
  required final pulumi.Input<AndroidKeyRestrictionsResponse>
  androidKeyRestrictions,

  /// A restriction for a specific service and optionally one or more specific methods. Requests are allowed if they match any of these restrictions. If no restrictions are specified, all targets are allowed.
  required final pulumi.Input<List<ApiTargetResponse>> apiTargets,

  /// The HTTP referrers (websites) that are allowed to use the key.
  required final pulumi.Input<BrowserKeyRestrictionsResponse>
  browserKeyRestrictions,

  /// The iOS apps that are allowed to use the key.
  required final pulumi.Input<IosKeyRestrictionsResponse> iosKeyRestrictions,

  /// The IP addresses of callers that are allowed to use the key.
  required final pulumi.Input<ServerKeyRestrictionsResponse>
  serverKeyRestrictions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidKeyRestrictions':
          pulumi.Input.mapInputValue<
            AndroidKeyRestrictionsResponse,
            Map<String, dynamic>
          >(androidKeyRestrictions, (value) => value.toMap()),
      'apiTargets':
          pulumi.Input.mapInputValue<
            List<ApiTargetResponse>,
            List<Map<String, dynamic>>
          >(
            apiTargets,
            (value) =>
                pulumi.Input.encodeList<
                  ApiTargetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'browserKeyRestrictions':
          pulumi.Input.mapInputValue<
            BrowserKeyRestrictionsResponse,
            Map<String, dynamic>
          >(browserKeyRestrictions, (value) => value.toMap()),
      'iosKeyRestrictions':
          pulumi.Input.mapInputValue<
            IosKeyRestrictionsResponse,
            Map<String, dynamic>
          >(iosKeyRestrictions, (value) => value.toMap()),
      'serverKeyRestrictions':
          pulumi.Input.mapInputValue<
            ServerKeyRestrictionsResponse,
            Map<String, dynamic>
          >(serverKeyRestrictions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidKeyRestrictions: pulumi.decodeObjectInput(
        map['androidKeyRestrictions'],
        AndroidKeyRestrictionsResponse.fromMap,
      ),
      apiTargets: pulumi.decodeInput(
        map['apiTargets'],
        (value) => pulumi.decodeObjectList(value, ApiTargetResponse.fromMap),
      ),
      browserKeyRestrictions: pulumi.decodeObjectInput(
        map['browserKeyRestrictions'],
        BrowserKeyRestrictionsResponse.fromMap,
      ),
      iosKeyRestrictions: pulumi.decodeObjectInput(
        map['iosKeyRestrictions'],
        IosKeyRestrictionsResponse.fromMap,
      ),
      serverKeyRestrictions: pulumi.decodeObjectInput(
        map['serverKeyRestrictions'],
        ServerKeyRestrictionsResponse.fromMap,
      ),
    );
  }
}
