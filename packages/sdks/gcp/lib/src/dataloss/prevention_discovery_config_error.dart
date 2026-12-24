// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_error_details.dart';

class const PreventionDiscoveryConfigError({
  /// A list of messages that carry the error details.
  final pulumi.Input<PreventionDiscoveryConfigErrorDetails?>? details,

  /// The times the error occurred. List includes the oldest timestamp and the last 9 timestamps.
  final pulumi.Input<String?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigErrorDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        PreventionDiscoveryConfigErrorDetails.fromMap,
      ),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
