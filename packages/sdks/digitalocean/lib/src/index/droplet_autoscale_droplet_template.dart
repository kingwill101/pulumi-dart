// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DropletAutoscaleDropletTemplate({
  /// Image slug of the Droplet Autoscale pool underlying resource(s).
  required final pulumi.Input<String> image,

  /// Boolean flag to enable IPv6 networking on the Droplet Autoscale pool underlying resource(s).
  final pulumi.Input<bool?>? ipv6,

  /// Project UUID to create the Droplet Autoscale pool underlying resource(s).
  final pulumi.Input<String?>? projectId,

  /// A boolean indicating whether to enables public networking for the Droplet or not. By default, this is always enabled on new droplets. But, by explicitly setting it to false, you can create a droplet with public networking entirely disabled.
  final pulumi.Input<bool?>? publicNetworking,

  /// Region slug of the Droplet Autoscale pool underlying resource(s).
  required final pulumi.Input<String> region,

  /// Size slug of the Droplet Autoscale pool underlying resource(s).
  required final pulumi.Input<String> size,

  /// SSH fingerprints to add to the Droplet Autoscale pool underlying resource(s).
  required final pulumi.Input<List<String>> sshKeys,

  /// List of tags to add to the Droplet Autoscale pool underlying resource(s).
  final pulumi.Input<List<String>?>? tags,

  /// Custom user data that can be added to the Droplet Autoscale pool underlying resource(s). This can be a
  /// cloud init script that user may configure to setup their application workload. Stored in the Terraform state; use `userDataWo` to avoid that.
  final pulumi.Input<String?>? userData,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The user data, as a write-only argument that is never stored in the Terraform state. Requires Terraform 1.11 or later and `userDataWoVersion`. Conflicts with `userData`.
  final pulumi.Input<String?>? userDataWo,

  /// An integer version of `userDataWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  final pulumi.Input<int?>? userDataWoVersion,

  /// VPC UUID to create the Droplet Autoscale pool underlying resource(s). If not provided, this is inferred
  /// from the specified `region` (default VPC).
  final pulumi.Input<String?>? vpcUuid,

  /// Boolean flag to enable metric agent on the Droplet Autoscale pool underlying resource(s). The
  /// metric agent enables collecting resource utilization metrics, which allows making resource based scaling decisions.
  final pulumi.Input<bool?>? withDropletAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image': image,
      'ipv6': ?ipv6,
      'projectId': ?projectId,
      'publicNetworking': ?publicNetworking,
      'region': region,
      'size': size,
      'sshKeys': sshKeys,
      'tags': ?tags,
      'userData': ?userData,
      'userDataWo': ?userDataWo,
      'userDataWoVersion': ?userDataWoVersion,
      'vpcUuid': ?vpcUuid,
      'withDropletAgent': ?withDropletAgent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeBool),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      publicNetworking: pulumi.decodeOptionalInput(
        map['publicNetworking'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      sshKeys: pulumi.decodeInput(
        map['sshKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      userDataWo: pulumi.decodeOptionalInput(
        map['userDataWo'],
        pulumi.decodeString,
      ),
      userDataWoVersion: pulumi.decodeOptionalInput(
        map['userDataWoVersion'],
        pulumi.decodeInt,
      ),
      vpcUuid: pulumi.decodeOptionalInput(map['vpcUuid'], pulumi.decodeString),
      withDropletAgent: pulumi.decodeOptionalInput(
        map['withDropletAgent'],
        pulumi.decodeBool,
      ),
    );
  }
}
