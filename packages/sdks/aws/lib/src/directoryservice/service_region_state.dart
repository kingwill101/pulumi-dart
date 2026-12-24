// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_region_vpc_settings.dart';

/// Input properties used for looking up and filtering ServiceRegion resources.
class const ServiceRegionState({
  /// The number of domain controllers desired in the replicated directory. Minimum value of `2`.
  final pulumi.Input<int?>? desiredNumberOfDomainControllers,

  /// The identifier of the directory to which you want to add Region replication.
  final pulumi.Input<String?>? directoryId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the Region where you want to add domain controllers for replication.
  final pulumi.Input<String?>? regionName,

  /// Map of tags to assign to this resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// VPC information in the replicated Region. Detailed below.
  final pulumi.Input<ServiceRegionVpcSettings?>? vpcSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredNumberOfDomainControllers': ?desiredNumberOfDomainControllers,
      'directoryId': ?directoryId,
      'region': ?region,
      'regionName': ?regionName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcSettings':
          ?pulumi.Input.mapOptionalInputValue<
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
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionName: pulumi.decodeOptionalInput(
        map['regionName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcSettings: pulumi.decodeOptionalObjectInput(
        map['vpcSettings'],
        ServiceRegionVpcSettings.fromMap,
      ),
    );
  }
}
