// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class Collection {
  /// The msi client id used to collect logging to blob storage. If it's null,backend will pick a registered endpoint identity to auth.
  final pulumi.Input<String?>? clientId;

  /// Enable or disable data collection.
  final pulumi.Input<dynamic>? dataCollectionMode;

  /// The data asset arm resource id. Client side will ensure data asset is pointing to the blob storage, and backend will collect data to the blob storage.
  final pulumi.Input<String?>? dataId;

  /// The sampling rate for collection. Sampling rate 1.0 means we collect 100% of data by default.
  final pulumi.Input<double?>? samplingRate;

  /// Creates a new [Collection].
  /// [clientId] The msi client id used to collect logging to blob storage. If it's null,backend will pick a registered endpoint identity to auth.
  /// [dataCollectionMode] Enable or disable data collection.
  /// [dataId] The data asset arm resource id. Client side will ensure data asset is pointing to the blob storage, and backend will collect data to the blob storage.
  /// [samplingRate] The sampling rate for collection. Sampling rate 1.0 means we collect 100% of data by default.
  new({
    this.clientId,
    pulumi.Input<dynamic>? dataCollectionMode,
    this.dataId,
    pulumi.Input<double?>? samplingRate,
  }) : dataCollectionMode =
           dataCollectionMode ?? pulumi.Input.fromValue('Disabled'),
       samplingRate = samplingRate ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'dataCollectionMode': ?dataCollectionMode,
      'dataId': ?dataId,
      'samplingRate': ?samplingRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      dataCollectionMode: pulumi.decodeOptionalInput(
        map['dataCollectionMode'],
        (value) => value,
      ),
      dataId: pulumi.decodeOptionalInput(map['dataId'], pulumi.decodeString),
      samplingRate: pulumi.decodeOptionalInput(
        map['samplingRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
