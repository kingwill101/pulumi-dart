import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_box_customer_disk_job_details.dart';
import 'data_box_disk_job_details.dart';
import 'data_box_heavy_job_details.dart';
import 'data_box_job_details.dart';
import 'job_delivery_info.dart';
import 'resource_identity.dart';
import 'sku.dart';

/// {@template pulumi_databox_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_databox_job_args_doc}
class JobArgs {
  /// Delivery Info of Job.
  final pulumi.Input<JobDeliveryInfo?>? deliveryInfo;

  /// Delivery type of Job.
  final pulumi.Input<dynamic>? deliveryType;

  /// Details of a job run. This field will only be sent for expand details filter.
  final pulumi.Input<dynamic>? details;

  /// Msi identity of the resource
  final pulumi.Input<ResourceIdentity?>? identity;

  /// The name of the job Resource within the specified resource group. job names must be between 3 and 24 characters in length and use any alphanumeric and underscore only
  final pulumi.Input<String?>? jobName;

  /// The location of the resource. This will be one of the supported and registered Azure Regions (e.g. West US, East US, Southeast Asia, etc.). The region of a resource cannot be changed once it is created, but if an identical region is specified on update the request will succeed.
  final pulumi.Input<String?>? location;

  /// The Resource Group Name
  final pulumi.Input<String> resourceGroupName;

  /// The sku type.
  final pulumi.Input<Sku> sku;

  /// The list of key value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups).
  final pulumi.Input<Map<String, String>?>? tags;

  /// Type of the data transfer.
  final pulumi.Input<dynamic> transferType;

  /// Creates a new [JobArgs].
  /// [deliveryInfo] Delivery Info of Job.
  /// [deliveryType] Delivery type of Job.
  /// [details] Details of a job run. This field will only be sent for expand details filter.
  /// [identity] Msi identity of the resource
  /// [jobName] The name of the job Resource within the specified resource group. job names must be between 3 and 24 characters in length and use any alphanumeric and underscore only
  /// [location] The location of the resource. This will be one of the supported and registered Azure Regions (e.g. West US, East US, Southeast Asia, etc.). The region of a resource cannot be changed once it is created, but if an identical region is specified on update the request will succeed.
  /// [resourceGroupName] The Resource Group Name
  /// [sku] The sku type.
  /// [tags] The list of key value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups).
  /// [transferType] Type of the data transfer.
  new({
    this.deliveryInfo,
    pulumi.Input<dynamic>? deliveryType,
    this.details,
    this.identity,
    this.jobName,
    this.location,
    required this.resourceGroupName,
    required this.sku,
    this.tags,
    required this.transferType,
  }) : deliveryType = deliveryType ?? pulumi.Input.fromValue('NonScheduled');

  /// Typed view of [details].
  pulumi.Output<JobArgsDetailsUnion?>? get detailsValue => switch (details) {
    null => null,
    final input => pulumi.decodeUnionInput<JobArgsDetailsUnion?>(
      input,
      (value) => value == null ? null : JobArgsDetailsUnion.fromValue(value),
    ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryInfo':
          ?pulumi.Input.mapOptionalInputValue<
            JobDeliveryInfo,
            Map<String, dynamic>
          >(deliveryInfo, (value) => value.toMap()),
      'deliveryType': ?deliveryType,
      'details': ?details,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'jobName': ?jobName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'transferType': transferType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryInfo: pulumi.decodeOptionalObjectInput(
        map['deliveryInfo'],
        JobDeliveryInfo.fromMap,
      ),
      deliveryType: pulumi.decodeOptionalInput(
        map['deliveryType'],
        (value) => value,
      ),
      details: pulumi.decodeOptionalInput(map['details'], (value) => value),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceIdentity.fromMap,
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transferType: pulumi.decodeInput(map['transferType'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'jobDetailsType' wire property.
sealed class JobArgsDetailsUnion implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JobArgsDetailsUnion item => item,
    DataBoxJobDetails item => JobArgsDetailsUnionAsDataBoxJobDetails(item),
    DataBoxCustomerDiskJobDetails item =>
      JobArgsDetailsUnionAsDataBoxCustomerDiskJobDetails(item),
    DataBoxDiskJobDetails item => JobArgsDetailsUnionAsDataBoxDiskJobDetails(
      item,
    ),
    DataBoxHeavyJobDetails item => JobArgsDetailsUnionAsDataBoxHeavyJobDetails(
      item,
    ),
    Map map => pulumi.decodeObject(map, JobArgsDetailsUnion.fromMap),
    _ => throw FormatException('Invalid JobArgsDetailsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobDetailsType']) {
    'DataBox' => JobArgsDetailsUnionAsDataBoxJobDetails(
      DataBoxJobDetails.fromMap(map),
    ),
    'DataBoxCustomerDisk' => JobArgsDetailsUnionAsDataBoxCustomerDiskJobDetails(
      DataBoxCustomerDiskJobDetails.fromMap(map),
    ),
    'DataBoxDisk' => JobArgsDetailsUnionAsDataBoxDiskJobDetails(
      DataBoxDiskJobDetails.fromMap(map),
    ),
    'DataBoxHeavy' => JobArgsDetailsUnionAsDataBoxHeavyJobDetails(
      DataBoxHeavyJobDetails.fromMap(map),
    ),
    _ => throw FormatException('Unknown JobArgsDetailsUnion discriminator'),
  };
}

final class const JobArgsDetailsUnionAsDataBoxJobDetails(
  final DataBoxJobDetails value,
) extends JobArgsDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobDetailsType': 'DataBox',
    ...value.toMap(),
  };
}

final class const JobArgsDetailsUnionAsDataBoxCustomerDiskJobDetails(
  final DataBoxCustomerDiskJobDetails value,
) extends JobArgsDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobDetailsType': 'DataBoxCustomerDisk',
    ...value.toMap(),
  };
}

final class const JobArgsDetailsUnionAsDataBoxDiskJobDetails(
  final DataBoxDiskJobDetails value,
) extends JobArgsDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobDetailsType': 'DataBoxDisk',
    ...value.toMap(),
  };
}

final class const JobArgsDetailsUnionAsDataBoxHeavyJobDetails(
  final DataBoxHeavyJobDetails value,
) extends JobArgsDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobDetailsType': 'DataBoxHeavy',
    ...value.toMap(),
  };
}
