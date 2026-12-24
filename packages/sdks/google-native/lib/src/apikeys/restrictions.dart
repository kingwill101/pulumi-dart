// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_key_restrictions.dart';
import 'api_target.dart';
import 'browser_key_restrictions.dart';
import 'ios_key_restrictions.dart';
import 'server_key_restrictions.dart';

/// Describes the restrictions on the key.
class const Restrictions({
  /// The Android apps that are allowed to use the key.
  final pulumi.Input<AndroidKeyRestrictions?>? androidKeyRestrictions,

  /// A restriction for a specific service and optionally one or more specific methods. Requests are allowed if they match any of these restrictions. If no restrictions are specified, all targets are allowed.
  final pulumi.Input<List<ApiTarget>?>? apiTargets,

  /// The HTTP referrers (websites) that are allowed to use the key.
  final pulumi.Input<BrowserKeyRestrictions?>? browserKeyRestrictions,

  /// The iOS apps that are allowed to use the key.
  final pulumi.Input<IosKeyRestrictions?>? iosKeyRestrictions,

  /// The IP addresses of callers that are allowed to use the key.
  final pulumi.Input<ServerKeyRestrictions?>? serverKeyRestrictions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'androidKeyRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            AndroidKeyRestrictions,
            Map<String, dynamic>
          >(androidKeyRestrictions, (value) => value.toMap()),
      'apiTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiTarget>,
            List<Map<String, dynamic>>
          >(
            apiTargets,
            (value) => pulumi.Input.encodeList<ApiTarget, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'browserKeyRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            BrowserKeyRestrictions,
            Map<String, dynamic>
          >(browserKeyRestrictions, (value) => value.toMap()),
      'iosKeyRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            IosKeyRestrictions,
            Map<String, dynamic>
          >(iosKeyRestrictions, (value) => value.toMap()),
      'serverKeyRestrictions':
          ?pulumi.Input.mapOptionalInputValue<
            ServerKeyRestrictions,
            Map<String, dynamic>
          >(serverKeyRestrictions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      androidKeyRestrictions: pulumi.decodeOptionalObjectInput(
        map['androidKeyRestrictions'],
        AndroidKeyRestrictions.fromMap,
      ),
      apiTargets: pulumi.decodeOptionalInput(
        map['apiTargets'],
        (value) => pulumi.decodeObjectList(value, ApiTarget.fromMap),
      ),
      browserKeyRestrictions: pulumi.decodeOptionalObjectInput(
        map['browserKeyRestrictions'],
        BrowserKeyRestrictions.fromMap,
      ),
      iosKeyRestrictions: pulumi.decodeOptionalObjectInput(
        map['iosKeyRestrictions'],
        IosKeyRestrictions.fromMap,
      ),
      serverKeyRestrictions: pulumi.decodeOptionalObjectInput(
        map['serverKeyRestrictions'],
        ServerKeyRestrictions.fromMap,
      ),
    );
  }
}
