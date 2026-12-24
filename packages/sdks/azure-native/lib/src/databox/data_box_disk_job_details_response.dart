import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_details_response.dart';
import 'data_box_account_copy_log_details_response.dart';
import 'data_box_customer_disk_copy_log_details_response.dart';
import 'data_box_disk_copy_log_details_response.dart';
import 'data_box_disk_copy_progress_response.dart';
import 'data_box_disk_granular_copy_log_details_response.dart';
import 'data_box_disk_granular_copy_progress_response.dart';
import 'data_box_heavy_account_copy_log_details_response.dart';
import 'data_export_details_response.dart';
import 'data_import_details_response.dart';
import 'datacenter_address_instruction_response_response.dart';
import 'datacenter_address_location_response_response.dart';
import 'device_erasure_details_response.dart';
import 'job_stages_response.dart';
import 'key_encryption_key_response.dart';
import 'last_mitigation_action_on_job_response.dart';
import 'package_shipping_details_response.dart';
import 'preferences_response.dart';
import 'reverse_shipping_details_response.dart';
import 'shipping_address_response.dart';

/// DataBox Disk Job Details.
class const DataBoxDiskJobDetailsResponse({
  /// Available actions on the job.
  required final pulumi.Input<List<String>> actions,

  /// Shared access key to download the chain of custody logs
  required final pulumi.Input<String> chainOfCustodySasKey,

  /// Contact details for notification and shipping.
  required final pulumi.Input<ContactDetailsResponse> contactDetails,

  /// List of copy log details.
  required final pulumi.Input<List<dynamic>> copyLogDetails,

  /// Copy progress per disk.
  required final pulumi.Input<List<DataBoxDiskCopyProgressResponse>>
  copyProgress,

  /// DataCenter code.
  required final pulumi.Input<String> dataCenterCode,

  /// Details of the data to be exported from azure.
  final pulumi.Input<List<DataExportDetailsResponse>?>? dataExportDetails,

  /// Details of the data to be imported into azure.
  final pulumi.Input<List<DataImportDetailsResponse>?>? dataImportDetails,

  /// Datacenter address to ship to, for the given sku and storage location.
  required final pulumi.Input<dynamic> datacenterAddress,

  /// Delivery package shipping details.
  required final pulumi.Input<PackageShippingDetailsResponse> deliveryPackage,

  /// Holds device data erasure details
  required final pulumi.Input<DeviceErasureDetailsResponse>
  deviceErasureDetails,

  /// Contains the map of disk serial number to the disk size being used for the job. Is returned only after the disks are shipped to the customer.
  required final pulumi.Input<Map<String, int>> disksAndSizeDetails,

  /// The expected size of the data, which needs to be transferred in this job, in terabytes.
  final pulumi.Input<int?>? expectedDataSizeInTeraBytes,

  /// Copy progress per disk.
  required final pulumi.Input<List<DataBoxDiskGranularCopyLogDetailsResponse>>
  granularCopyLogDetails,

  /// Copy progress per disk.
  required final pulumi.Input<List<DataBoxDiskGranularCopyProgressResponse>>
  granularCopyProgress,

  /// Indicates the type of job details.
  /// Expected value is 'DataBoxDisk'.
  required final pulumi.Input<String> jobDetailsType,

  /// List of stages that run in the job.
  required final pulumi.Input<List<JobStagesResponse>> jobStages,

  /// Details about which key encryption type is being used.
  final pulumi.Input<KeyEncryptionKeyResponse?>? keyEncryptionKey,

  /// Last mitigation action performed on the job.
  required final pulumi.Input<LastMitigationActionOnJobResponse>
  lastMitigationActionOnJob,

  /// User entered passkey for DataBox Disk job.
  final pulumi.Input<String?>? passkey,

  /// Preferences for the order.
  final pulumi.Input<PreferencesResponse?>? preferences,

  /// User preference on what size disks are needed for the job. The map is from the disk size in TB to the count. Eg. {2,5} means 5 disks of 2 TB size. Key is string but will be checked against an int.
  final pulumi.Input<Map<String, int>?>? preferredDisks,

  /// Return package shipping details.
  required final pulumi.Input<PackageShippingDetailsResponse> returnPackage,

  /// Shared access key to download the return shipment label
  required final pulumi.Input<String> reverseShipmentLabelSasKey,

  /// Optional Reverse Shipping details for order.
  final pulumi.Input<ReverseShippingDetailsResponse?>? reverseShippingDetails,

  /// Shipping address of the customer.
  final pulumi.Input<ShippingAddressResponse?>? shippingAddress,
}) {
  /// Typed view of [copyLogDetails].
  pulumi.Output<List<DataBoxDiskJobDetailsResponseCopyLogDetailsUnion>>
  get copyLogDetailsValue => copyLogDetails
      .toOutput()
      .apply<List<DataBoxDiskJobDetailsResponseCopyLogDetailsUnion>>(
        (items) =>
            pulumi.decodeList<DataBoxDiskJobDetailsResponseCopyLogDetailsUnion>(
              items,
              DataBoxDiskJobDetailsResponseCopyLogDetailsUnion.fromValue,
            ),
      );

  /// Typed view of [datacenterAddress].
  pulumi.Output<DataBoxDiskJobDetailsResponseDatacenterAddressUnion>
  get datacenterAddressValue => pulumi
      .decodeUnionInput<DataBoxDiskJobDetailsResponseDatacenterAddressUnion>(
        datacenterAddress,
        DataBoxDiskJobDetailsResponseDatacenterAddressUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'chainOfCustodySasKey': chainOfCustodySasKey,
      'contactDetails':
          pulumi.Input.mapInputValue<
            ContactDetailsResponse,
            Map<String, dynamic>
          >(contactDetails, (value) => value.toMap()),
      'copyLogDetails': copyLogDetails,
      'copyProgress':
          pulumi.Input.mapInputValue<
            List<DataBoxDiskCopyProgressResponse>,
            List<Map<String, dynamic>>
          >(
            copyProgress,
            (value) =>
                pulumi.Input.encodeList<
                  DataBoxDiskCopyProgressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataCenterCode': dataCenterCode,
      'dataExportDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataExportDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            dataExportDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DataExportDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataImportDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataImportDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            dataImportDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DataImportDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'datacenterAddress': datacenterAddress,
      'deliveryPackage':
          pulumi.Input.mapInputValue<
            PackageShippingDetailsResponse,
            Map<String, dynamic>
          >(deliveryPackage, (value) => value.toMap()),
      'deviceErasureDetails':
          pulumi.Input.mapInputValue<
            DeviceErasureDetailsResponse,
            Map<String, dynamic>
          >(deviceErasureDetails, (value) => value.toMap()),
      'disksAndSizeDetails': disksAndSizeDetails,
      'expectedDataSizeInTeraBytes': ?expectedDataSizeInTeraBytes,
      'granularCopyLogDetails':
          pulumi.Input.mapInputValue<
            List<DataBoxDiskGranularCopyLogDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            granularCopyLogDetails,
            (value) =>
                pulumi.Input.encodeList<
                  DataBoxDiskGranularCopyLogDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'granularCopyProgress':
          pulumi.Input.mapInputValue<
            List<DataBoxDiskGranularCopyProgressResponse>,
            List<Map<String, dynamic>>
          >(
            granularCopyProgress,
            (value) =>
                pulumi.Input.encodeList<
                  DataBoxDiskGranularCopyProgressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jobDetailsType': jobDetailsType,
      'jobStages':
          pulumi.Input.mapInputValue<
            List<JobStagesResponse>,
            List<Map<String, dynamic>>
          >(
            jobStages,
            (value) =>
                pulumi.Input.encodeList<
                  JobStagesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keyEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            KeyEncryptionKeyResponse,
            Map<String, dynamic>
          >(keyEncryptionKey, (value) => value.toMap()),
      'lastMitigationActionOnJob':
          pulumi.Input.mapInputValue<
            LastMitigationActionOnJobResponse,
            Map<String, dynamic>
          >(lastMitigationActionOnJob, (value) => value.toMap()),
      'passkey': ?passkey,
      'preferences':
          ?pulumi.Input.mapOptionalInputValue<
            PreferencesResponse,
            Map<String, dynamic>
          >(preferences, (value) => value.toMap()),
      'preferredDisks': ?preferredDisks,
      'returnPackage':
          pulumi.Input.mapInputValue<
            PackageShippingDetailsResponse,
            Map<String, dynamic>
          >(returnPackage, (value) => value.toMap()),
      'reverseShipmentLabelSasKey': reverseShipmentLabelSasKey,
      'reverseShippingDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ReverseShippingDetailsResponse,
            Map<String, dynamic>
          >(reverseShippingDetails, (value) => value.toMap()),
      'shippingAddress':
          ?pulumi.Input.mapOptionalInputValue<
            ShippingAddressResponse,
            Map<String, dynamic>
          >(shippingAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      chainOfCustodySasKey: pulumi.decodeInput(
        map['chainOfCustodySasKey'],
        pulumi.decodeString,
      ),
      contactDetails: pulumi.decodeObjectInput(
        map['contactDetails'],
        ContactDetailsResponse.fromMap,
      ),
      copyLogDetails: pulumi.decodeInput(
        map['copyLogDetails'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      copyProgress: pulumi.decodeInput(
        map['copyProgress'],
        (value) => pulumi.decodeObjectList(
          value,
          DataBoxDiskCopyProgressResponse.fromMap,
        ),
      ),
      dataCenterCode: pulumi.decodeInput(
        map['dataCenterCode'],
        pulumi.decodeString,
      ),
      dataExportDetails: pulumi.decodeOptionalInput(
        map['dataExportDetails'],
        (value) =>
            pulumi.decodeObjectList(value, DataExportDetailsResponse.fromMap),
      ),
      dataImportDetails: pulumi.decodeOptionalInput(
        map['dataImportDetails'],
        (value) =>
            pulumi.decodeObjectList(value, DataImportDetailsResponse.fromMap),
      ),
      datacenterAddress: pulumi.decodeInput(
        map['datacenterAddress'],
        (value) => value,
      ),
      deliveryPackage: pulumi.decodeObjectInput(
        map['deliveryPackage'],
        PackageShippingDetailsResponse.fromMap,
      ),
      deviceErasureDetails: pulumi.decodeObjectInput(
        map['deviceErasureDetails'],
        DeviceErasureDetailsResponse.fromMap,
      ),
      disksAndSizeDetails: pulumi.decodeInput(
        map['disksAndSizeDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      expectedDataSizeInTeraBytes: pulumi.decodeOptionalInput(
        map['expectedDataSizeInTeraBytes'],
        pulumi.decodeInt,
      ),
      granularCopyLogDetails: pulumi.decodeInput(
        map['granularCopyLogDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          DataBoxDiskGranularCopyLogDetailsResponse.fromMap,
        ),
      ),
      granularCopyProgress: pulumi.decodeInput(
        map['granularCopyProgress'],
        (value) => pulumi.decodeObjectList(
          value,
          DataBoxDiskGranularCopyProgressResponse.fromMap,
        ),
      ),
      jobDetailsType: pulumi.decodeInput(
        map['jobDetailsType'],
        pulumi.decodeString,
      ),
      jobStages: pulumi.decodeInput(
        map['jobStages'],
        (value) => pulumi.decodeObjectList(value, JobStagesResponse.fromMap),
      ),
      keyEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKey'],
        KeyEncryptionKeyResponse.fromMap,
      ),
      lastMitigationActionOnJob: pulumi.decodeObjectInput(
        map['lastMitigationActionOnJob'],
        LastMitigationActionOnJobResponse.fromMap,
      ),
      passkey: pulumi.decodeOptionalInput(map['passkey'], pulumi.decodeString),
      preferences: pulumi.decodeOptionalObjectInput(
        map['preferences'],
        PreferencesResponse.fromMap,
      ),
      preferredDisks: pulumi.decodeOptionalInput(
        map['preferredDisks'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      returnPackage: pulumi.decodeObjectInput(
        map['returnPackage'],
        PackageShippingDetailsResponse.fromMap,
      ),
      reverseShipmentLabelSasKey: pulumi.decodeInput(
        map['reverseShipmentLabelSasKey'],
        pulumi.decodeString,
      ),
      reverseShippingDetails: pulumi.decodeOptionalObjectInput(
        map['reverseShippingDetails'],
        ReverseShippingDetailsResponse.fromMap,
      ),
      shippingAddress: pulumi.decodeOptionalObjectInput(
        map['shippingAddress'],
        ShippingAddressResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'copyLogDetailsType' wire property.
sealed class DataBoxDiskJobDetailsResponseCopyLogDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataBoxDiskJobDetailsResponseCopyLogDetailsUnion item => item,
    DataBoxAccountCopyLogDetailsResponse item =>
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
        item,
      ),
    DataBoxCustomerDiskCopyLogDetailsResponse item =>
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
        item,
      ),
    DataBoxDiskCopyLogDetailsResponse item =>
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
        item,
      ),
    DataBoxHeavyAccountCopyLogDetailsResponse item =>
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataBoxDiskJobDetailsResponseCopyLogDetailsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['copyLogDetailsType']) {
    'DataBox' =>
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
        DataBoxAccountCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxCustomerDisk' =>
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
        DataBoxCustomerDiskCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxDisk' =>
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
        DataBoxDiskCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxHeavy' =>
      DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
        DataBoxHeavyAccountCopyLogDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataBoxDiskJobDetailsResponseCopyLogDetailsUnion discriminator',
    ),
  };
}

final class const DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
  final DataBoxAccountCopyLogDetailsResponse value,
) extends DataBoxDiskJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBox',
    ...value.toMap(),
  };
}

final class const DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
  final DataBoxCustomerDiskCopyLogDetailsResponse value,
) extends DataBoxDiskJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxCustomerDisk',
    ...value.toMap(),
  };
}

final class const DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
  final DataBoxDiskCopyLogDetailsResponse value,
) extends DataBoxDiskJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxDisk',
    ...value.toMap(),
  };
}

final class const DataBoxDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
  final DataBoxHeavyAccountCopyLogDetailsResponse value,
) extends DataBoxDiskJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxHeavy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'datacenterAddressType' wire property.
sealed class DataBoxDiskJobDetailsResponseDatacenterAddressUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataBoxDiskJobDetailsResponseDatacenterAddressUnion item => item,
    DatacenterAddressInstructionResponseResponse item =>
      DataBoxDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
        item,
      ),
    DatacenterAddressLocationResponseResponse item =>
      DataBoxDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataBoxDiskJobDetailsResponseDatacenterAddressUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataBoxDiskJobDetailsResponseDatacenterAddressUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['datacenterAddressType']) {
    'DatacenterAddressInstruction' =>
      DataBoxDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
        DatacenterAddressInstructionResponseResponse.fromMap(map),
      ),
    'DatacenterAddressLocation' =>
      DataBoxDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
        DatacenterAddressLocationResponseResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataBoxDiskJobDetailsResponseDatacenterAddressUnion discriminator',
    ),
  };
}

final class const DataBoxDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
  final DatacenterAddressInstructionResponseResponse value,
) extends DataBoxDiskJobDetailsResponseDatacenterAddressUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datacenterAddressType': 'DatacenterAddressInstruction',
    ...value.toMap(),
  };
}

final class const DataBoxDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
  final DatacenterAddressLocationResponseResponse value,
) extends DataBoxDiskJobDetailsResponseDatacenterAddressUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datacenterAddressType': 'DatacenterAddressLocation',
    ...value.toMap(),
  };
}
