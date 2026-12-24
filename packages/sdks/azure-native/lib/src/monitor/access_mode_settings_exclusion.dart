// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties that define the scope private link mode settings exclusion item. This setting applies to a specific private endpoint connection and overrides the default settings for that private endpoint connection.
class const AccessModeSettingsExclusion({
  /// Specifies the access mode of ingestion through the specified private endpoint connection in the exclusion.
  final pulumi.Input<dynamic>? ingestionAccessMode,

  /// The private endpoint connection name associated to the private endpoint on which we want to apply the specific access mode settings.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// Specifies the access mode of queries through the specified private endpoint connection in the exclusion.
  final pulumi.Input<dynamic>? queryAccessMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestionAccessMode': ?ingestionAccessMode,
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'queryAccessMode': ?queryAccessMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestionAccessMode: pulumi.decodeOptionalInput(
        map['ingestionAccessMode'],
        (value) => value,
      ),
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      queryAccessMode: pulumi.decodeOptionalInput(
        map['queryAccessMode'],
        (value) => value,
      ),
    );
  }
}
