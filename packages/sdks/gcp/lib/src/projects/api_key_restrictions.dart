// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_key_restrictions_android_key_restrictions.dart';
import 'api_key_restrictions_api_target.dart';
import 'api_key_restrictions_browser_key_restrictions.dart';
import 'api_key_restrictions_ios_key_restrictions.dart';
import 'api_key_restrictions_server_key_restrictions.dart';

class const ApiKeyRestrictions({
  /// The Android apps that are allowed to use the key.
  final pulumi.Input<ApiKeyRestrictionsAndroidKeyRestrictions?>?
  androidKeyRestrictions,

  /// A restriction for a specific service and optionally one or more specific methods. Requests are allowed if they match any of these restrictions. If no restrictions are specified, all targets are allowed.
  final pulumi.Input<List<ApiKeyRestrictionsApiTarget>?>? apiTargets,

  /// The HTTP referrers (websites) that are allowed to use the key.
  final pulumi.Input<ApiKeyRestrictionsBrowserKeyRestrictions?>?
  browserKeyRestrictions,

  /// The iOS apps that are allowed to use the key.
  final pulumi.Input<ApiKeyRestrictionsIosKeyRestrictions?>? iosKeyRestrictions,

  /// The IP addresses of callers that are allowed to use the key.
  final pulumi.Input<ApiKeyRestrictionsServerKeyRestrictions?>?
  serverKeyRestrictions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidKeyRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            ApiKeyRestrictionsAndroidKeyRestrictions,
            Map<String, dynamic>
          >(androidKeyRestrictions, (value) => value.toMap()),
      'apiTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiKeyRestrictionsApiTarget>,
            List<Map<String, dynamic>>
          >(
            apiTargets,
            (value) =>
                pulumi.Input.encodeList<
                  ApiKeyRestrictionsApiTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'browserKeyRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            ApiKeyRestrictionsBrowserKeyRestrictions,
            Map<String, dynamic>
          >(browserKeyRestrictions, (value) => value.toMap()),
      'iosKeyRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            ApiKeyRestrictionsIosKeyRestrictions,
            Map<String, dynamic>
          >(iosKeyRestrictions, (value) => value.toMap()),
      'serverKeyRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            ApiKeyRestrictionsServerKeyRestrictions,
            Map<String, dynamic>
          >(serverKeyRestrictions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidKeyRestrictions: pulumi.decodeOptionalObjectInput(
        map['androidKeyRestrictions'],
        ApiKeyRestrictionsAndroidKeyRestrictions.fromMap,
      ),
      apiTargets: pulumi.decodeOptionalInput(
        map['apiTargets'],
        (value) =>
            pulumi.decodeObjectList(value, ApiKeyRestrictionsApiTarget.fromMap),
      ),
      browserKeyRestrictions: pulumi.decodeOptionalObjectInput(
        map['browserKeyRestrictions'],
        ApiKeyRestrictionsBrowserKeyRestrictions.fromMap,
      ),
      iosKeyRestrictions: pulumi.decodeOptionalObjectInput(
        map['iosKeyRestrictions'],
        ApiKeyRestrictionsIosKeyRestrictions.fromMap,
      ),
      serverKeyRestrictions: pulumi.decodeOptionalObjectInput(
        map['serverKeyRestrictions'],
        ApiKeyRestrictionsServerKeyRestrictions.fromMap,
      ),
    );
  }
}
