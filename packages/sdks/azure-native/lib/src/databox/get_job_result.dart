import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_error_response.dart';
import 'data_box_customer_disk_job_details_response.dart';
import 'data_box_disk_job_details_response.dart';
import 'data_box_heavy_job_details_response.dart';
import 'data_box_job_details_response.dart';
import 'job_delivery_info_response.dart';
import 'resource_identity_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getJob.
class GetJobResult {
  /// Flag to indicate if all devices associated with the job are lost.
  final bool? allDevicesLost;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Reason for cancellation.
  final String? cancellationReason;

  /// Name of the stage where delay might be present.
  final String? delayedStage;

  /// Delivery Info of Job.
  final JobDeliveryInfoResponse? deliveryInfo;

  /// Delivery type of Job.
  final String? deliveryType;

  /// Details of a job run. This field will only be sent for expand details filter.
  final dynamic details;

  /// Top level error for the job.
  final CloudErrorResponse? error;

  /// Id of the object.
  final String? id;

  /// Msi identity of the resource
  final ResourceIdentityResponse? identity;

  /// Describes whether the job is cancellable or not.
  final bool? isCancellable;

  /// Flag to indicate cancellation of scheduled job.
  final bool? isCancellableWithoutFee;

  /// Describes whether the job is deletable or not.
  final bool? isDeletable;

  /// Is Prepare To Ship Enabled on this job
  final bool? isPrepareToShipEnabled;

  /// Describes whether the shipping address is editable or not.
  final bool? isShippingAddressEditable;

  /// The location of the resource. This will be one of the supported and registered Azure Regions (e.g. West US, East US, Southeast Asia, etc.). The region of a resource cannot be changed once it is created, but if an identical region is specified on update the request will succeed.
  final String? location;

  /// Name of the object.
  final String? name;

  /// The Editable status for Reverse Shipping Address and Contact Info
  final String? reverseShippingDetailsUpdate;

  /// The Editable status for Reverse Transport preferences
  final String? reverseTransportPreferenceUpdate;

  /// The sku type.
  final SkuResponse? sku;

  /// Time at which the job was started in UTC ISO 8601 format.
  final String? startTime;

  /// Name of the stage which is in progress.
  final String? status;

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData;

  /// The list of key value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups).
  final Map<String, String>? tags;

  /// Type of the data transfer.
  final String? transferType;

  /// Type of the object.
  final String? type;

  /// Creates a new [GetJobResult].
  /// [allDevicesLost] Flag to indicate if all devices associated with the job are lost.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [cancellationReason] Reason for cancellation.
  /// [delayedStage] Name of the stage where delay might be present.
  /// [deliveryInfo] Delivery Info of Job.
  /// [deliveryType] Delivery type of Job.
  /// [details] Details of a job run. This field will only be sent for expand details filter.
  /// [error] Top level error for the job.
  /// [id] Id of the object.
  /// [identity] Msi identity of the resource
  /// [isCancellable] Describes whether the job is cancellable or not.
  /// [isCancellableWithoutFee] Flag to indicate cancellation of scheduled job.
  /// [isDeletable] Describes whether the job is deletable or not.
  /// [isPrepareToShipEnabled] Is Prepare To Ship Enabled on this job
  /// [isShippingAddressEditable] Describes whether the shipping address is editable or not.
  /// [location] The location of the resource. This will be one of the supported and registered Azure Regions (e.g. West US, East US, Southeast Asia, etc.). The region of a resource cannot be changed once it is created, but if an identical region is specified on update the request will succeed.
  /// [name] Name of the object.
  /// [reverseShippingDetailsUpdate] The Editable status for Reverse Shipping Address and Contact Info
  /// [reverseTransportPreferenceUpdate] The Editable status for Reverse Transport preferences
  /// [sku] The sku type.
  /// [startTime] Time at which the job was started in UTC ISO 8601 format.
  /// [status] Name of the stage which is in progress.
  /// [systemData] Metadata pertaining to creation and last modification of the resource.
  /// [tags] The list of key value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups).
  /// [transferType] Type of the data transfer.
  /// [type] Type of the object.
  new({
    this.allDevicesLost,
    this.azureApiVersion,
    this.cancellationReason,
    this.delayedStage,
    this.deliveryInfo,
    String? deliveryType,
    this.details,
    this.error,
    this.id,
    this.identity,
    this.isCancellable,
    this.isCancellableWithoutFee,
    this.isDeletable,
    this.isPrepareToShipEnabled,
    this.isShippingAddressEditable,
    this.location,
    this.name,
    this.reverseShippingDetailsUpdate,
    this.reverseTransportPreferenceUpdate,
    this.sku,
    this.startTime,
    this.status,
    this.systemData,
    this.tags,
    this.transferType,
    this.type,
  }) : deliveryType = deliveryType ?? 'NonScheduled';

  /// Typed view of [details].
  GetJobResultDetailsUnion? get detailsValue =>
      pulumi.decodeOptional(details, GetJobResultDetailsUnion.fromValue);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allDevicesLost': ?allDevicesLost,
      'azureApiVersion': ?azureApiVersion,
      'cancellationReason': ?cancellationReason,
      'delayedStage': ?delayedStage,
      'deliveryInfo': ?deliveryInfo?.toMap(),
      'deliveryType': ?deliveryType,
      'details': ?details,
      'error': ?error?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'isCancellable': ?isCancellable,
      'isCancellableWithoutFee': ?isCancellableWithoutFee,
      'isDeletable': ?isDeletable,
      'isPrepareToShipEnabled': ?isPrepareToShipEnabled,
      'isShippingAddressEditable': ?isShippingAddressEditable,
      'location': ?location,
      'name': ?name,
      'reverseShippingDetailsUpdate': ?reverseShippingDetailsUpdate,
      'reverseTransportPreferenceUpdate': ?reverseTransportPreferenceUpdate,
      'sku': ?sku?.toMap(),
      'startTime': ?startTime,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'transferType': ?transferType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allDevicesLost: pulumi.decodeOptional(
        map['allDevicesLost'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cancellationReason: pulumi.decodeOptional(
        map['cancellationReason'],
        pulumi.decodeString,
      ),
      delayedStage: pulumi.decodeOptional(
        map['delayedStage'],
        pulumi.decodeString,
      ),
      deliveryInfo: pulumi.decodeNullableObject(
        map['deliveryInfo'],
        JobDeliveryInfoResponse.fromMap,
      ),
      deliveryType: pulumi.decodeOptional(
        map['deliveryType'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptional(map['details'], (value) => value),
      error: pulumi.decodeNullableObject(
        map['error'],
        CloudErrorResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ResourceIdentityResponse.fromMap,
      ),
      isCancellable: pulumi.decodeOptional(
        map['isCancellable'],
        pulumi.decodeBool,
      ),
      isCancellableWithoutFee: pulumi.decodeOptional(
        map['isCancellableWithoutFee'],
        pulumi.decodeBool,
      ),
      isDeletable: pulumi.decodeOptional(map['isDeletable'], pulumi.decodeBool),
      isPrepareToShipEnabled: pulumi.decodeOptional(
        map['isPrepareToShipEnabled'],
        pulumi.decodeBool,
      ),
      isShippingAddressEditable: pulumi.decodeOptional(
        map['isShippingAddressEditable'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reverseShippingDetailsUpdate: pulumi.decodeOptional(
        map['reverseShippingDetailsUpdate'],
        pulumi.decodeString,
      ),
      reverseTransportPreferenceUpdate: pulumi.decodeOptional(
        map['reverseTransportPreferenceUpdate'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transferType: pulumi.decodeOptional(
        map['transferType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'jobDetailsType' wire property.
sealed class GetJobResultDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetJobResultDetailsUnion item => item,
    DataBoxJobDetailsResponse item =>
      GetJobResultDetailsUnionAsDataBoxJobDetailsResponse(item),
    DataBoxCustomerDiskJobDetailsResponse item =>
      GetJobResultDetailsUnionAsDataBoxCustomerDiskJobDetailsResponse(item),
    DataBoxDiskJobDetailsResponse item =>
      GetJobResultDetailsUnionAsDataBoxDiskJobDetailsResponse(item),
    DataBoxHeavyJobDetailsResponse item =>
      GetJobResultDetailsUnionAsDataBoxHeavyJobDetailsResponse(item),
    Map map => pulumi.decodeObject(map, GetJobResultDetailsUnion.fromMap),
    _ => throw FormatException('Invalid GetJobResultDetailsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobDetailsType']) {
    'DataBox' => GetJobResultDetailsUnionAsDataBoxJobDetailsResponse(
      DataBoxJobDetailsResponse.fromMap(map),
    ),
    'DataBoxCustomerDisk' =>
      GetJobResultDetailsUnionAsDataBoxCustomerDiskJobDetailsResponse(
        DataBoxCustomerDiskJobDetailsResponse.fromMap(map),
      ),
    'DataBoxDisk' => GetJobResultDetailsUnionAsDataBoxDiskJobDetailsResponse(
      DataBoxDiskJobDetailsResponse.fromMap(map),
    ),
    'DataBoxHeavy' => GetJobResultDetailsUnionAsDataBoxHeavyJobDetailsResponse(
      DataBoxHeavyJobDetailsResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown GetJobResultDetailsUnion discriminator',
    ),
  };
}

final class const GetJobResultDetailsUnionAsDataBoxJobDetailsResponse(
  final DataBoxJobDetailsResponse value,
) extends GetJobResultDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobDetailsType': 'DataBox',
    ...value.toMap(),
  };
}

final class const GetJobResultDetailsUnionAsDataBoxCustomerDiskJobDetailsResponse(
  final DataBoxCustomerDiskJobDetailsResponse value,
) extends GetJobResultDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobDetailsType': 'DataBoxCustomerDisk',
    ...value.toMap(),
  };
}

final class const GetJobResultDetailsUnionAsDataBoxDiskJobDetailsResponse(
  final DataBoxDiskJobDetailsResponse value,
) extends GetJobResultDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobDetailsType': 'DataBoxDisk',
    ...value.toMap(),
  };
}

final class const GetJobResultDetailsUnionAsDataBoxHeavyJobDetailsResponse(
  final DataBoxHeavyJobDetailsResponse value,
) extends GetJobResultDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobDetailsType': 'DataBoxHeavy',
    ...value.toMap(),
  };
}
