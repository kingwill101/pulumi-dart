// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDropletAutoscaleDropletTemplate({
  /// Droplet image
  required final pulumi.Input<String> image,

  /// Enable droplet IPv6
  required final pulumi.Input<bool> ipv6,

  /// Droplet project ID
  required final pulumi.Input<String> projectId,

  /// Enables public networking for the Droplet. By default, this is always enabled on new Droplets, but by explicitly setting it to false, you can create a Droplet with public networking entirely disabled.
  required final pulumi.Input<bool> publicNetworking,

  /// Droplet region
  required final pulumi.Input<String> region,

  /// Droplet size
  required final pulumi.Input<String> size,

  /// Droplet SSH keys
  required final pulumi.Input<List<String>> sshKeys,

  /// Droplet tags
  required final pulumi.Input<List<String>> tags,

  /// Droplet user data
  required final pulumi.Input<String> userData,

  /// Droplet VPC UUID
  required final pulumi.Input<String> vpcUuid,

  /// Enable droplet agent
  required final pulumi.Input<bool> withDropletAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image': image,
      'ipv6': ipv6,
      'projectId': projectId,
      'publicNetworking': publicNetworking,
      'region': region,
      'size': size,
      'sshKeys': sshKeys,
      'tags': tags,
      'userData': userData,
      'vpcUuid': vpcUuid,
      'withDropletAgent': withDropletAgent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      ipv6: pulumi.decodeInput(map['ipv6'], pulumi.decodeBool),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      publicNetworking: pulumi.decodeInput(
        map['publicNetworking'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      sshKeys: pulumi.decodeInput(
        map['sshKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userData: pulumi.decodeInput(map['userData'], pulumi.decodeString),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
      withDropletAgent: pulumi.decodeInput(
        map['withDropletAgent'],
        pulumi.decodeBool,
      ),
    );
  }
}
