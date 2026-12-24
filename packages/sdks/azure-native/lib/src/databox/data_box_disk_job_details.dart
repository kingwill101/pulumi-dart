// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_details.dart';
import 'data_export_details.dart';
import 'data_import_details.dart';
import 'key_encryption_key.dart';
import 'preferences.dart';
import 'reverse_shipping_details.dart';
import 'shipping_address.dart';

/// DataBox Disk Job Details.
class const DataBoxDiskJobDetails({
  /// Contact details for notification and shipping.
  required final pulumi.Input<ContactDetails> contactDetails,

  /// Details of the data to be exported from azure.
  final pulumi.Input<List<DataExportDetails>?>? dataExportDetails,

  /// Details of the data to be imported into azure.
  final pulumi.Input<List<DataImportDetails>?>? dataImportDetails,

  /// The expected size of the data, which needs to be transferred in this job, in terabytes.
  final pulumi.Input<int?>? expectedDataSizeInTeraBytes,

  /// Indicates the type of job details.
  /// Expected value is 'DataBoxDisk'.
  required final pulumi.Input<String> jobDetailsType,

  /// Details about which key encryption type is being used.
  final pulumi.Input<KeyEncryptionKey?>? keyEncryptionKey,

  /// User entered passkey for DataBox Disk job.
  final pulumi.Input<String?>? passkey,

  /// Preferences for the order.
  final pulumi.Input<Preferences?>? preferences,

  /// User preference on what size disks are needed for the job. The map is from the disk size in TB to the count. Eg. {2,5} means 5 disks of 2 TB size. Key is string but will be checked against an int.
  final pulumi.Input<Map<String, int>?>? preferredDisks,

  /// Optional Reverse Shipping details for order.
  final pulumi.Input<ReverseShippingDetails?>? reverseShippingDetails,

  /// Shipping address of the customer.
  final pulumi.Input<ShippingAddress?>? shippingAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactDetails':
          pulumi.Input.mapInputValue<ContactDetails, Map<String, dynamic>>(
            contactDetails,
            (value) => value.toMap(),
          ),
      'dataExportDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataExportDetails>,
            List<Map<String, dynamic>>
          >(
            dataExportDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DataExportDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataImportDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataImportDetails>,
            List<Map<String, dynamic>>
          >(
            dataImportDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DataImportDetails,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expectedDataSizeInTeraBytes': ?expectedDataSizeInTeraBytes,
      'jobDetailsType': jobDetailsType,
      'keyEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            KeyEncryptionKey,
            Map<String, dynamic>
          >(keyEncryptionKey, (value) => value.toMap()),
      'passkey': ?passkey,
      'preferences':
          ?pulumi.Input.mapOptionalInputValue<
            Preferences,
            Map<String, dynamic>
          >(preferences, (value) => value.toMap()),
      'preferredDisks': ?preferredDisks,
      'reverseShippingDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ReverseShippingDetails,
            Map<String, dynamic>
          >(reverseShippingDetails, (value) => value.toMap()),
      'shippingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ShippingAddress,
            Map<String, dynamic>
          >(shippingAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactDetails: pulumi.decodeObjectInput(
        map['contactDetails'],
        ContactDetails.fromMap,
      ),
      dataExportDetails: pulumi.decodeOptionalInput(
        map['dataExportDetails'],
        (value) => pulumi.decodeObjectList(value, DataExportDetails.fromMap),
      ),
      dataImportDetails: pulumi.decodeOptionalInput(
        map['dataImportDetails'],
        (value) => pulumi.decodeObjectList(value, DataImportDetails.fromMap),
      ),
      expectedDataSizeInTeraBytes: pulumi.decodeOptionalInput(
        map['expectedDataSizeInTeraBytes'],
        pulumi.decodeInt,
      ),
      jobDetailsType: pulumi.decodeInput(
        map['jobDetailsType'],
        pulumi.decodeString,
      ),
      keyEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKey'],
        KeyEncryptionKey.fromMap,
      ),
      passkey: pulumi.decodeOptionalInput(map['passkey'], pulumi.decodeString),
      preferences: pulumi.decodeOptionalObjectInput(
        map['preferences'],
        Preferences.fromMap,
      ),
      preferredDisks: pulumi.decodeOptionalInput(
        map['preferredDisks'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      reverseShippingDetails: pulumi.decodeOptionalObjectInput(
        map['reverseShippingDetails'],
        ReverseShippingDetails.fromMap,
      ),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        ShippingAddress.fromMap,
      ),
    );
  }
}
