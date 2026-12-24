// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_region_vpc_settings.dart';

/// {@template pulumi_directoryservice_service_region_service_region_args_doc}
/// The set of arguments for ServiceRegion.
/// {@endtemplate}
/// {@macro pulumi_directoryservice_service_region_service_region_args_doc}
class const ServiceRegionArgs({
  /// The number of domain controllers desired in the replicated directory. Minimum value of `2`.
  final pulumi.Input<int?>? desiredNumberOfDomainControllers,

  /// The identifier of the directory to which you want to add Region replication.
  required final pulumi.Input<String> directoryId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the Region where you want to add domain controllers for replication.
  required final pulumi.Input<String> regionName,

  /// Map of tags to assign to this resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// VPC information in the replicated Region. Detailed below.
  required final pulumi.Input<ServiceRegionVpcSettings> vpcSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredNumberOfDomainControllers': ?desiredNumberOfDomainControllers,
      'directoryId': directoryId,
      'region': ?region,
      'regionName': regionName,
      'tags': ?tags,
      'vpcSettings':
          pulumi.Input.mapInputValue<
            ServiceRegionVpcSettings,
            Map<String, dynamic>
          >(vpcSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredNumberOfDomainControllers: pulumi.decodeOptionalInput(
        map['desiredNumberOfDomainControllers'],
        pulumi.decodeInt,
      ),
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionName: pulumi.decodeInput(map['regionName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcSettings: pulumi.decodeObjectInput(
        map['vpcSettings'],
        ServiceRegionVpcSettings.fromMap,
      ),
    );
  }
}
