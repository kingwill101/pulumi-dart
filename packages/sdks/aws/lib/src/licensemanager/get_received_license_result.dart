// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_received_license_consumption_configuration.dart';
import 'get_received_license_entitlement.dart';
import 'get_received_license_issuer.dart';
import 'get_received_license_license_metadata.dart';
import 'get_received_license_received_metadata.dart';
import 'get_received_license_validity.dart';

/// Result data returned by getReceivedLicense.
class const GetReceivedLicenseResult({
  /// Granted license beneficiary. This is in the form of the ARN of the root user of the account.
  final String? beneficiary,

  /// Configuration for consumption of the license. Detailed below
  final List<GetReceivedLicenseConsumptionConfiguration>?
  consumptionConfigurations,

  /// Creation time of the granted license in RFC 3339 format.
  final String? createTime,

  /// License entitlements. Detailed below
  final List<GetReceivedLicenseEntitlement>? entitlements,

  /// Home Region of the granted license.
  final String? homeRegion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Granted license issuer. Detailed below
  final List<GetReceivedLicenseIssuer>? issuers,

  /// ARN of the license.
  final String? licenseArn,

  /// Granted license metadata. This is in the form of a set of all meta data. Detailed below
  final List<GetReceivedLicenseLicenseMetadata>? licenseMetadatas,

  /// License name.
  final String? licenseName,

  /// Product name.
  /// * `productSku ` - Product SKU.
  final String? productName,
  final String? productSku,

  /// Granted license received metadata. Detailed below
  final List<GetReceivedLicenseReceivedMetadata>? receivedMetadatas,
  final String? region,

  /// Granted license status.
  final String? status,

  /// Date and time range during which the granted license is valid, in ISO8601-UTC format. Detailed below
  final List<GetReceivedLicenseValidity>? validities,

  /// Version of the granted license.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'beneficiary': ?beneficiary,
      'consumptionConfigurations': ?switch (consumptionConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReceivedLicenseConsumptionConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'entitlements': ?switch (entitlements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReceivedLicenseEntitlement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'homeRegion': ?homeRegion,
      'id': ?id,
      'issuers': ?switch (issuers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReceivedLicenseIssuer,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'licenseArn': ?licenseArn,
      'licenseMetadatas': ?switch (licenseMetadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReceivedLicenseLicenseMetadata,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'licenseName': ?licenseName,
      'productName': ?productName,
      'productSku': ?productSku,
      'receivedMetadatas': ?switch (receivedMetadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReceivedLicenseReceivedMetadata,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'status': ?status,
      'validities': ?switch (validities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReceivedLicenseValidity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      beneficiary: pulumi.decodeOptional(
        map['beneficiary'],
        pulumi.decodeString,
      ),
      consumptionConfigurations: pulumi.decodeOptional(
        map['consumptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReceivedLicenseConsumptionConfiguration.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      entitlements: pulumi.decodeOptional(
        map['entitlements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReceivedLicenseEntitlement.fromMap,
        ),
      ),
      homeRegion: pulumi.decodeOptional(map['homeRegion'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issuers: pulumi.decodeOptional(
        map['issuers'],
        (value) =>
            pulumi.decodeObjectList(value, GetReceivedLicenseIssuer.fromMap),
      ),
      licenseArn: pulumi.decodeOptional(map['licenseArn'], pulumi.decodeString),
      licenseMetadatas: pulumi.decodeOptional(
        map['licenseMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReceivedLicenseLicenseMetadata.fromMap,
        ),
      ),
      licenseName: pulumi.decodeOptional(
        map['licenseName'],
        pulumi.decodeString,
      ),
      productName: pulumi.decodeOptional(
        map['productName'],
        pulumi.decodeString,
      ),
      productSku: pulumi.decodeOptional(map['productSku'], pulumi.decodeString),
      receivedMetadatas: pulumi.decodeOptional(
        map['receivedMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReceivedLicenseReceivedMetadata.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      validities: pulumi.decodeOptional(
        map['validities'],
        (value) =>
            pulumi.decodeObjectList(value, GetReceivedLicenseValidity.fromMap),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
