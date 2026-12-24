// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorRoutingRuleForwardingConfiguration({
  /// Specifies the name of the Backend Pool to forward the incoming traffic to.
  required final pulumi.Input<String> backendPoolName,

  /// Specify the minimum caching duration (in ISO8601 notation e.g. `P1DT2H` for 1 day and 2 hours). Needs to be greater than 0 and smaller than 365 days. `cacheDuration` works only in combination with `cacheEnabled` set to `true`.
  final pulumi.Input<String?>? cacheDuration,

  /// Specifies whether to Enable caching or not. Valid options are `true` or `false`. Defaults to `false`.
  final pulumi.Input<bool?>? cacheEnabled,

  /// Defines cache behaviour in relation to query string parameters. Valid options are `StripAll`, `StripAllExcept`, `StripOnly` or `StripNone`. Defaults to `StripAll`.
  final pulumi.Input<String?>? cacheQueryParameterStripDirective,

  /// Specify query parameters (array). Works only in combination with `cacheQueryParameterStripDirective` set to `StripAllExcept` or `StripOnly`.
  final pulumi.Input<List<String>?>? cacheQueryParameters,

  /// Whether to use dynamic compression when caching. Valid options are `true` or `false`. Defaults to `false`.
  final pulumi.Input<bool?>? cacheUseDynamicCompression,

  /// Path to use when constructing the request to forward to the backend. This functions as a URL Rewrite. Default behaviour preserves the URL path.
  final pulumi.Input<String?>? customForwardingPath,

  /// Protocol to use when redirecting. Valid options are `HttpOnly`, `HttpsOnly`, or `MatchRequest`. Defaults to `HttpsOnly`.
  final pulumi.Input<String?>? forwardingProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPoolName': backendPoolName,
      'cacheDuration': ?cacheDuration,
      'cacheEnabled': ?cacheEnabled,
      'cacheQueryParameterStripDirective': ?cacheQueryParameterStripDirective,
      'cacheQueryParameters': ?cacheQueryParameters,
      'cacheUseDynamicCompression': ?cacheUseDynamicCompression,
      'customForwardingPath': ?customForwardingPath,
      'forwardingProtocol': ?forwardingProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPoolName: pulumi.decodeInput(
        map['backendPoolName'],
        pulumi.decodeString,
      ),
      cacheDuration: pulumi.decodeOptionalInput(
        map['cacheDuration'],
        pulumi.decodeString,
      ),
      cacheEnabled: pulumi.decodeOptionalInput(
        map['cacheEnabled'],
        pulumi.decodeBool,
      ),
      cacheQueryParameterStripDirective: pulumi.decodeOptionalInput(
        map['cacheQueryParameterStripDirective'],
        pulumi.decodeString,
      ),
      cacheQueryParameters: pulumi.decodeOptionalInput(
        map['cacheQueryParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cacheUseDynamicCompression: pulumi.decodeOptionalInput(
        map['cacheUseDynamicCompression'],
        pulumi.decodeBool,
      ),
      customForwardingPath: pulumi.decodeOptionalInput(
        map['customForwardingPath'],
        pulumi.decodeString,
      ),
      forwardingProtocol: pulumi.decodeOptionalInput(
        map['forwardingProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
