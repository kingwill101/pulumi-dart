import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_details_response.dart';
import 'data_box_account_copy_log_details_response.dart';
import 'data_box_customer_disk_copy_log_details_response.dart';
import 'data_box_customer_disk_copy_progress_response.dart';
import 'data_box_disk_copy_log_details_response.dart';
import 'data_box_heavy_account_copy_log_details_response.dart';
import 'data_export_details_response.dart';
import 'data_import_details_response.dart';
import 'datacenter_address_instruction_response_response.dart';
import 'datacenter_address_location_response_response.dart';
import 'device_erasure_details_response.dart';
import 'export_disk_details_response.dart';
import 'import_disk_details_response.dart';
import 'job_stages_response.dart';
import 'key_encryption_key_response.dart';
import 'last_mitigation_action_on_job_response.dart';
import 'package_carrier_details_response.dart';
import 'package_carrier_info_response.dart';
import 'package_shipping_details_response.dart';
import 'preferences_response.dart';
import 'reverse_shipping_details_response.dart';
import 'shipping_address_response.dart';

/// Customer disk job details.
class DataBoxCustomerDiskJobDetailsResponse {
  /// Available actions on the job.
  final pulumi.Input<List<String>> actions;

  /// Shared access key to download the chain of custody logs
  final pulumi.Input<String> chainOfCustodySasKey;

  /// Contact details for notification and shipping.
  final pulumi.Input<ContactDetailsResponse> contactDetails;

  /// List of copy log details.
  final pulumi.Input<List<dynamic>> copyLogDetails;

  /// Copy progress per disk.
  final pulumi.Input<List<DataBoxCustomerDiskCopyProgressResponse>>
  copyProgress;

  /// DataCenter code.
  final pulumi.Input<String> dataCenterCode;

  /// Details of the data to be exported from azure.
  final pulumi.Input<List<DataExportDetailsResponse>?>? dataExportDetails;

  /// Details of the data to be imported into azure.
  final pulumi.Input<List<DataImportDetailsResponse>?>? dataImportDetails;

  /// Datacenter address to ship to, for the given sku and storage location.
  final pulumi.Input<dynamic> datacenterAddress;

  /// Delivery package shipping details.
  final pulumi.Input<PackageCarrierInfoResponse> deliverToDcPackageDetails;

  /// Delivery package shipping details.
  final pulumi.Input<PackageShippingDetailsResponse> deliveryPackage;

  /// Holds device data erasure details
  final pulumi.Input<DeviceErasureDetailsResponse> deviceErasureDetails;

  /// Flag to indicate if disk manifest should be backed-up in the Storage Account.
  final pulumi.Input<bool?>? enableManifestBackup;

  /// The expected size of the data, which needs to be transferred in this job, in terabytes.
  final pulumi.Input<int?>? expectedDataSizeInTeraBytes;

  /// Contains the map of disk serial number to the disk details for export jobs.
  final pulumi.Input<Map<String, ExportDiskDetailsResponse>>
  exportDiskDetailsCollection;

  /// Contains the map of disk serial number to the disk details for import jobs.
  final pulumi.Input<Map<String, ImportDiskDetailsResponse>?>?
  importDiskDetailsCollection;

  /// Indicates the type of job details.
  /// Expected value is 'DataBoxCustomerDisk'.
  final pulumi.Input<String> jobDetailsType;

  /// List of stages that run in the job.
  final pulumi.Input<List<JobStagesResponse>> jobStages;

  /// Details about which key encryption type is being used.
  final pulumi.Input<KeyEncryptionKeyResponse?>? keyEncryptionKey;

  /// Last mitigation action performed on the job.
  final pulumi.Input<LastMitigationActionOnJobResponse>
  lastMitigationActionOnJob;

  /// Preferences for the order.
  final pulumi.Input<PreferencesResponse?>? preferences;

  /// Return package shipping details.
  final pulumi.Input<PackageShippingDetailsResponse> returnPackage;

  /// Return package shipping details.
  final pulumi.Input<PackageCarrierDetailsResponse>
  returnToCustomerPackageDetails;

  /// Shared access key to download the return shipment label
  final pulumi.Input<String> reverseShipmentLabelSasKey;

  /// Optional Reverse Shipping details for order.
  final pulumi.Input<ReverseShippingDetailsResponse?>? reverseShippingDetails;

  /// Shipping address of the customer.
  final pulumi.Input<ShippingAddressResponse?>? shippingAddress;

  /// Creates a new [DataBoxCustomerDiskJobDetailsResponse].
  /// [actions] Available actions on the job.
  /// [chainOfCustodySasKey] Shared access key to download the chain of custody logs
  /// [contactDetails] Contact details for notification and shipping.
  /// [copyLogDetails] List of copy log details.
  /// [copyProgress] Copy progress per disk.
  /// [dataCenterCode] DataCenter code.
  /// [dataExportDetails] Details of the data to be exported from azure.
  /// [dataImportDetails] Details of the data to be imported into azure.
  /// [datacenterAddress] Datacenter address to ship to, for the given sku and storage location.
  /// [deliverToDcPackageDetails] Delivery package shipping details.
  /// [deliveryPackage] Delivery package shipping details.
  /// [deviceErasureDetails] Holds device data erasure details
  /// [enableManifestBackup] Flag to indicate if disk manifest should be backed-up in the Storage Account.
  /// [expectedDataSizeInTeraBytes] The expected size of the data, which needs to be transferred in this job, in terabytes.
  /// [exportDiskDetailsCollection] Contains the map of disk serial number to the disk details for export jobs.
  /// [importDiskDetailsCollection] Contains the map of disk serial number to the disk details for import jobs.
  /// [jobDetailsType] Indicates the type of job details.
  /// [jobStages] List of stages that run in the job.
  /// [keyEncryptionKey] Details about which key encryption type is being used.
  /// [lastMitigationActionOnJob] Last mitigation action performed on the job.
  /// [preferences] Preferences for the order.
  /// [returnPackage] Return package shipping details.
  /// [returnToCustomerPackageDetails] Return package shipping details.
  /// [reverseShipmentLabelSasKey] Shared access key to download the return shipment label
  /// [reverseShippingDetails] Optional Reverse Shipping details for order.
  /// [shippingAddress] Shipping address of the customer.
  new({
    required this.actions,
    required this.chainOfCustodySasKey,
    required this.contactDetails,
    required this.copyLogDetails,
    required this.copyProgress,
    required this.dataCenterCode,
    this.dataExportDetails,
    this.dataImportDetails,
    required this.datacenterAddress,
    required this.deliverToDcPackageDetails,
    required this.deliveryPackage,
    required this.deviceErasureDetails,
    pulumi.Input<bool?>? enableManifestBackup,
    this.expectedDataSizeInTeraBytes,
    required this.exportDiskDetailsCollection,
    this.importDiskDetailsCollection,
    required this.jobDetailsType,
    required this.jobStages,
    this.keyEncryptionKey,
    required this.lastMitigationActionOnJob,
    this.preferences,
    required this.returnPackage,
    required this.returnToCustomerPackageDetails,
    required this.reverseShipmentLabelSasKey,
    this.reverseShippingDetails,
    this.shippingAddress,
  }) : enableManifestBackup =
           enableManifestBackup ?? pulumi.Input.fromValue(false);

  /// Typed view of [copyLogDetails].
  pulumi.Output<List<DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion>>
  get copyLogDetailsValue => copyLogDetails
      .toOutput()
      .apply<List<DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion>>(
        (items) =>
            pulumi.decodeList<
              DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion
            >(
              items,
              DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [datacenterAddress].
  pulumi.Output<DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion>
  get datacenterAddressValue =>
      pulumi.decodeUnionInput<
        DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion
      >(
        datacenterAddress,
        DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion.fromValue,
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
            List<DataBoxCustomerDiskCopyProgressResponse>,
            List<Map<String, dynamic>>
          >(
            copyProgress,
            (value) =>
                pulumi.Input.encodeList<
                  DataBoxCustomerDiskCopyProgressResponse,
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
      'deliverToDcPackageDetails':
          pulumi.Input.mapInputValue<
            PackageCarrierInfoResponse,
            Map<String, dynamic>
          >(deliverToDcPackageDetails, (value) => value.toMap()),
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
      'enableManifestBackup': ?enableManifestBackup,
      'expectedDataSizeInTeraBytes': ?expectedDataSizeInTeraBytes,
      'exportDiskDetailsCollection':
          pulumi.Input.mapInputValue<
            Map<String, ExportDiskDetailsResponse>,
            Map<String, Map<String, dynamic>>
          >(
            exportDiskDetailsCollection,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ExportDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'importDiskDetailsCollection':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ImportDiskDetailsResponse>,
            Map<String, Map<String, dynamic>>
          >(
            importDiskDetailsCollection,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ImportDiskDetailsResponse,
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
      'preferences':
          ?pulumi.Input.mapOptionalInputValue<
            PreferencesResponse,
            Map<String, dynamic>
          >(preferences, (value) => value.toMap()),
      'returnPackage':
          pulumi.Input.mapInputValue<
            PackageShippingDetailsResponse,
            Map<String, dynamic>
          >(returnPackage, (value) => value.toMap()),
      'returnToCustomerPackageDetails':
          pulumi.Input.mapInputValue<
            PackageCarrierDetailsResponse,
            Map<String, dynamic>
          >(returnToCustomerPackageDetails, (value) => value.toMap()),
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
          DataBoxCustomerDiskCopyProgressResponse.fromMap,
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
      deliverToDcPackageDetails: pulumi.decodeObjectInput(
        map['deliverToDcPackageDetails'],
        PackageCarrierInfoResponse.fromMap,
      ),
      deliveryPackage: pulumi.decodeObjectInput(
        map['deliveryPackage'],
        PackageShippingDetailsResponse.fromMap,
      ),
      deviceErasureDetails: pulumi.decodeObjectInput(
        map['deviceErasureDetails'],
        DeviceErasureDetailsResponse.fromMap,
      ),
      enableManifestBackup: pulumi.decodeOptionalInput(
        map['enableManifestBackup'],
        pulumi.decodeBool,
      ),
      expectedDataSizeInTeraBytes: pulumi.decodeOptionalInput(
        map['expectedDataSizeInTeraBytes'],
        pulumi.decodeInt,
      ),
      exportDiskDetailsCollection: pulumi.decodeInput(
        map['exportDiskDetailsCollection'],
        (value) =>
            pulumi.decodeObjectMap(value, ExportDiskDetailsResponse.fromMap),
      ),
      importDiskDetailsCollection: pulumi.decodeOptionalInput(
        map['importDiskDetailsCollection'],
        (value) =>
            pulumi.decodeObjectMap(value, ImportDiskDetailsResponse.fromMap),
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
      preferences: pulumi.decodeOptionalObjectInput(
        map['preferences'],
        PreferencesResponse.fromMap,
      ),
      returnPackage: pulumi.decodeObjectInput(
        map['returnPackage'],
        PackageShippingDetailsResponse.fromMap,
      ),
      returnToCustomerPackageDetails: pulumi.decodeObjectInput(
        map['returnToCustomerPackageDetails'],
        PackageCarrierDetailsResponse.fromMap,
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
sealed class DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion item => item,
    DataBoxAccountCopyLogDetailsResponse item =>
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
        item,
      ),
    DataBoxCustomerDiskCopyLogDetailsResponse item =>
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
        item,
      ),
    DataBoxDiskCopyLogDetailsResponse item =>
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
        item,
      ),
    DataBoxHeavyAccountCopyLogDetailsResponse item =>
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['copyLogDetailsType']) {
    'DataBox' =>
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
        DataBoxAccountCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxCustomerDisk' =>
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
        DataBoxCustomerDiskCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxDisk' =>
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
        DataBoxDiskCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxHeavy' =>
      DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
        DataBoxHeavyAccountCopyLogDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion discriminator',
    ),
  };
}

final class const DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
  final DataBoxAccountCopyLogDetailsResponse value,
) extends DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBox',
    ...value.toMap(),
  };
}

final class const DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
  final DataBoxCustomerDiskCopyLogDetailsResponse value,
) extends DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxCustomerDisk',
    ...value.toMap(),
  };
}

final class const DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
  final DataBoxDiskCopyLogDetailsResponse value,
) extends DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxDisk',
    ...value.toMap(),
  };
}

final class const DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
  final DataBoxHeavyAccountCopyLogDetailsResponse value,
) extends DataBoxCustomerDiskJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxHeavy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'datacenterAddressType' wire property.
sealed class DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion item => item,
    DatacenterAddressInstructionResponseResponse item =>
      DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
        item,
      ),
    DatacenterAddressLocationResponseResponse item =>
      DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['datacenterAddressType']) {
    'DatacenterAddressInstruction' =>
      DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
        DatacenterAddressInstructionResponseResponse.fromMap(map),
      ),
    'DatacenterAddressLocation' =>
      DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
        DatacenterAddressLocationResponseResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion discriminator',
    ),
  };
}

final class const DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
  final DatacenterAddressInstructionResponseResponse value,
) extends DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datacenterAddressType': 'DatacenterAddressInstruction',
    ...value.toMap(),
  };
}

final class const DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
  final DatacenterAddressLocationResponseResponse value,
) extends DataBoxCustomerDiskJobDetailsResponseDatacenterAddressUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datacenterAddressType': 'DatacenterAddressLocation',
    ...value.toMap(),
  };
}
