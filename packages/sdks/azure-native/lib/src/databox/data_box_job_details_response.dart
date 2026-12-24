import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_details_response.dart';
import 'copy_progress_response.dart';
import 'data_box_account_copy_log_details_response.dart';
import 'data_box_customer_disk_copy_log_details_response.dart';
import 'data_box_disk_copy_log_details_response.dart';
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

/// Databox Job Details
class const DataBoxJobDetailsResponse({
  /// Available actions on the job.
  required final pulumi.Input<List<String>> actions,

  /// Shared access key to download the chain of custody logs
  required final pulumi.Input<String> chainOfCustodySasKey,

  /// Contact details for notification and shipping.
  required final pulumi.Input<ContactDetailsResponse> contactDetails,

  /// List of copy log details.
  required final pulumi.Input<List<dynamic>> copyLogDetails,

  /// Copy progress per storage account.
  required final pulumi.Input<List<CopyProgressResponse>> copyProgress,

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

  /// Set Device password for unlocking Databox. Should not be passed for TransferType:ExportFromAzure jobs. If this is not passed, the service will generate password itself. This will not be returned in Get Call. Password Requirements :  Password must be minimum of 12 and maximum of 64 characters. Password must have at least one uppercase alphabet, one number and one special character. Password cannot have the following characters : IilLoO0 Password can have only alphabets, numbers and these characters : @#\-$%^!+=;:_()]+
  final pulumi.Input<String?>? devicePassword,

  /// The expected size of the data, which needs to be transferred in this job, in terabytes.
  final pulumi.Input<int?>? expectedDataSizeInTeraBytes,

  /// Indicates the type of job details.
  /// Expected value is 'DataBox'.
  required final pulumi.Input<String> jobDetailsType,

  /// List of stages that run in the job.
  required final pulumi.Input<List<JobStagesResponse>> jobStages,

  /// Details about which key encryption type is being used.
  final pulumi.Input<KeyEncryptionKeyResponse?>? keyEncryptionKey,

  /// Last mitigation action performed on the job.
  required final pulumi.Input<LastMitigationActionOnJobResponse>
  lastMitigationActionOnJob,

  /// Preferences for the order.
  final pulumi.Input<PreferencesResponse?>? preferences,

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
  pulumi.Output<List<DataBoxJobDetailsResponseCopyLogDetailsUnion>>
  get copyLogDetailsValue => copyLogDetails
      .toOutput()
      .apply<List<DataBoxJobDetailsResponseCopyLogDetailsUnion>>(
        (items) =>
            pulumi.decodeList<DataBoxJobDetailsResponseCopyLogDetailsUnion>(
              items,
              DataBoxJobDetailsResponseCopyLogDetailsUnion.fromValue,
            ),
      );

  /// Typed view of [datacenterAddress].
  pulumi.Output<DataBoxJobDetailsResponseDatacenterAddressUnion>
  get datacenterAddressValue =>
      pulumi.decodeUnionInput<DataBoxJobDetailsResponseDatacenterAddressUnion>(
        datacenterAddress,
        DataBoxJobDetailsResponseDatacenterAddressUnion.fromValue,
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
            List<CopyProgressResponse>,
            List<Map<String, dynamic>>
          >(
            copyProgress,
            (value) =>
                pulumi.Input.encodeList<
                  CopyProgressResponse,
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
      'devicePassword': ?devicePassword,
      'expectedDataSizeInTeraBytes': ?expectedDataSizeInTeraBytes,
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
        (value) => pulumi.decodeObjectList(value, CopyProgressResponse.fromMap),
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
      devicePassword: pulumi.decodeOptionalInput(
        map['devicePassword'],
        pulumi.decodeString,
      ),
      expectedDataSizeInTeraBytes: pulumi.decodeOptionalInput(
        map['expectedDataSizeInTeraBytes'],
        pulumi.decodeInt,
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
sealed class DataBoxJobDetailsResponseCopyLogDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataBoxJobDetailsResponseCopyLogDetailsUnion item => item,
    DataBoxAccountCopyLogDetailsResponse item =>
      DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
        item,
      ),
    DataBoxCustomerDiskCopyLogDetailsResponse item =>
      DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
        item,
      ),
    DataBoxDiskCopyLogDetailsResponse item =>
      DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
        item,
      ),
    DataBoxHeavyAccountCopyLogDetailsResponse item =>
      DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataBoxJobDetailsResponseCopyLogDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataBoxJobDetailsResponseCopyLogDetailsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['copyLogDetailsType']) {
    'DataBox' =>
      DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
        DataBoxAccountCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxCustomerDisk' =>
      DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
        DataBoxCustomerDiskCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxDisk' =>
      DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
        DataBoxDiskCopyLogDetailsResponse.fromMap(map),
      ),
    'DataBoxHeavy' =>
      DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
        DataBoxHeavyAccountCopyLogDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataBoxJobDetailsResponseCopyLogDetailsUnion discriminator',
    ),
  };
}

final class const DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxAccountCopyLogDetailsResponse(
  final DataBoxAccountCopyLogDetailsResponse value,
) extends DataBoxJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBox',
    ...value.toMap(),
  };
}

final class const DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxCustomerDiskCopyLogDetailsResponse(
  final DataBoxCustomerDiskCopyLogDetailsResponse value,
) extends DataBoxJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxCustomerDisk',
    ...value.toMap(),
  };
}

final class const DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxDiskCopyLogDetailsResponse(
  final DataBoxDiskCopyLogDetailsResponse value,
) extends DataBoxJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxDisk',
    ...value.toMap(),
  };
}

final class const DataBoxJobDetailsResponseCopyLogDetailsUnionAsDataBoxHeavyAccountCopyLogDetailsResponse(
  final DataBoxHeavyAccountCopyLogDetailsResponse value,
) extends DataBoxJobDetailsResponseCopyLogDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'copyLogDetailsType': 'DataBoxHeavy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'datacenterAddressType' wire property.
sealed class DataBoxJobDetailsResponseDatacenterAddressUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataBoxJobDetailsResponseDatacenterAddressUnion item => item,
    DatacenterAddressInstructionResponseResponse item =>
      DataBoxJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
        item,
      ),
    DatacenterAddressLocationResponseResponse item =>
      DataBoxJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataBoxJobDetailsResponseDatacenterAddressUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataBoxJobDetailsResponseDatacenterAddressUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['datacenterAddressType']) {
    'DatacenterAddressInstruction' =>
      DataBoxJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
        DatacenterAddressInstructionResponseResponse.fromMap(map),
      ),
    'DatacenterAddressLocation' =>
      DataBoxJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
        DatacenterAddressLocationResponseResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataBoxJobDetailsResponseDatacenterAddressUnion discriminator',
    ),
  };
}

final class const DataBoxJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressInstructionResponseResponse(
  final DatacenterAddressInstructionResponseResponse value,
) extends DataBoxJobDetailsResponseDatacenterAddressUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datacenterAddressType': 'DatacenterAddressInstruction',
    ...value.toMap(),
  };
}

final class const DataBoxJobDetailsResponseDatacenterAddressUnionAsDatacenterAddressLocationResponseResponse(
  final DatacenterAddressLocationResponseResponse value,
) extends DataBoxJobDetailsResponseDatacenterAddressUnion {
  @override
  Map<String, dynamic> toMap() => {
    'datacenterAddressType': 'DatacenterAddressLocation',
    ...value.toMap(),
  };
}
