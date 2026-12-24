// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_cache_behavior_settings_forwarded_cookies.dart';
import 'distribution_cache_behavior_settings_forwarded_headers.dart';
import 'distribution_cache_behavior_settings_forwarded_query_strings.dart';

class const DistributionCacheBehaviorSettings({
  /// HTTP methods that are processed and forwarded to the distribution's origin.
  final pulumi.Input<String?>? allowedHttpMethods,

  /// HTTP method responses that are cached by your distribution.
  final pulumi.Input<String?>? cachedHttpMethods,

  /// Default amount of time that objects stay in the distribution's cache before the distribution forwards another request to the origin to determine whether the content has been updated.
  final pulumi.Input<int?>? defaultTtl,

  /// Cookies that are forwarded to the origin. Your content is cached based on the cookies that are forwarded. See below.
  final pulumi.Input<DistributionCacheBehaviorSettingsForwardedCookies?>?
  forwardedCookies,

  /// Headers that are forwarded to the origin. Your content is cached based on the headers that are forwarded. See below.
  final pulumi.Input<DistributionCacheBehaviorSettingsForwardedHeaders?>?
  forwardedHeaders,

  /// Query strings that are forwarded to the origin. Your content is cached based on the query strings that are forwarded. See below.
  final pulumi.Input<DistributionCacheBehaviorSettingsForwardedQueryStrings?>?
  forwardedQueryStrings,

  /// Maximum amount of time that objects stay in the distribution's cache before the distribution forwards another request to the origin to determine whether the object has been updated.
  final pulumi.Input<int?>? maximumTtl,

  /// Minimum amount of time that objects stay in the distribution's cache before the distribution forwards another request to the origin to determine whether the object has been updated.
  final pulumi.Input<int?>? minimumTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHttpMethods': ?allowedHttpMethods,
      'cachedHttpMethods': ?cachedHttpMethods,
      'defaultTtl': ?defaultTtl,
      'forwardedCookies':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionCacheBehaviorSettingsForwardedCookies,
            Map<String, dynamic>
          >(forwardedCookies, (value) => value.toMap()),
      'forwardedHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionCacheBehaviorSettingsForwardedHeaders,
            Map<String, dynamic>
          >(forwardedHeaders, (value) => value.toMap()),
      'forwardedQueryStrings':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionCacheBehaviorSettingsForwardedQueryStrings,
            Map<String, dynamic>
          >(forwardedQueryStrings, (value) => value.toMap()),
      'maximumTtl': ?maximumTtl,
      'minimumTtl': ?minimumTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedHttpMethods: pulumi.decodeOptionalInput(
        map['allowedHttpMethods'],
        pulumi.decodeString,
      ),
      cachedHttpMethods: pulumi.decodeOptionalInput(
        map['cachedHttpMethods'],
        pulumi.decodeString,
      ),
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeInt,
      ),
      forwardedCookies: pulumi.decodeOptionalObjectInput(
        map['forwardedCookies'],
        DistributionCacheBehaviorSettingsForwardedCookies.fromMap,
      ),
      forwardedHeaders: pulumi.decodeOptionalObjectInput(
        map['forwardedHeaders'],
        DistributionCacheBehaviorSettingsForwardedHeaders.fromMap,
      ),
      forwardedQueryStrings: pulumi.decodeOptionalObjectInput(
        map['forwardedQueryStrings'],
        DistributionCacheBehaviorSettingsForwardedQueryStrings.fromMap,
      ),
      maximumTtl: pulumi.decodeOptionalInput(
        map['maximumTtl'],
        pulumi.decodeInt,
      ),
      minimumTtl: pulumi.decodeOptionalInput(
        map['minimumTtl'],
        pulumi.decodeInt,
      ),
    );
  }
}
