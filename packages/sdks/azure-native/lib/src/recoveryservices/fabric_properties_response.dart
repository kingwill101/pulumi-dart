// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_details_response.dart';
import 'health_error_response.dart';

/// Fabric properties.
class const FabricPropertiesResponse({
  /// BCDR state of the fabric.
  final pulumi.Input<String?>? bcdrState,

  /// Fabric specific settings.
  final pulumi.Input<dynamic>? customDetails,

  /// Encryption details for the fabric.
  final pulumi.Input<EncryptionDetailsResponse?>? encryptionDetails,

  /// Friendly name of the fabric.
  final pulumi.Input<String?>? friendlyName,

  /// Health of fabric.
  final pulumi.Input<String?>? health,

  /// Fabric health error details.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrorDetails,

  /// Dra Registration Id.
  final pulumi.Input<String?>? internalIdentifier,

  /// Rollover encryption details for the fabric.
  final pulumi.Input<EncryptionDetailsResponse?>? rolloverEncryptionDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bcdrState': ?bcdrState,
      'customDetails': ?customDetails,
      'encryptionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionDetailsResponse,
            Map<String, dynamic>
          >(encryptionDetails, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'health': ?health,
      'healthErrorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internalIdentifier': ?internalIdentifier,
      'rolloverEncryptionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionDetailsResponse,
            Map<String, dynamic>
          >(rolloverEncryptionDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bcdrState: pulumi.decodeOptionalInput(
        map['bcdrState'],
        pulumi.decodeString,
      ),
      customDetails: pulumi.decodeOptionalInput(
        map['customDetails'],
        (value) => value,
      ),
      encryptionDetails: pulumi.decodeOptionalObjectInput(
        map['encryptionDetails'],
        EncryptionDetailsResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeOptionalInput(map['health'], pulumi.decodeString),
      healthErrorDetails: pulumi.decodeOptionalInput(
        map['healthErrorDetails'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      internalIdentifier: pulumi.decodeOptionalInput(
        map['internalIdentifier'],
        pulumi.decodeString,
      ),
      rolloverEncryptionDetails: pulumi.decodeOptionalObjectInput(
        map['rolloverEncryptionDetails'],
        EncryptionDetailsResponse.fromMap,
      ),
    );
  }
}
