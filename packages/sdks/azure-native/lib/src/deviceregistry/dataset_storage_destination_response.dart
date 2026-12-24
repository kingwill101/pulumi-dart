// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_destination_configuration_response.dart';

/// The type for a storage destination.
class const DatasetStorageDestinationResponse({
  /// The storage destination configuration.
  required final pulumi.Input<StorageDestinationConfigurationResponse>
  configuration,

  /// The set of supported dataset destinations for an asset.
  /// Expected value is 'Storage'.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            StorageDestinationConfigurationResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        StorageDestinationConfigurationResponse.fromMap,
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
