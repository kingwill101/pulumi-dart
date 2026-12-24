// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Result data returned by getNetworkFabricTopology.
class const GetNetworkFabricTopologyResult({
  /// Gets the configuration state.
  final String? configurationState,

  /// The error object.
  final ErrorDetailResponse? error,

  /// URL for the details of the response.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationState': ?configurationState,
      'error': ?error?.toMap(),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
