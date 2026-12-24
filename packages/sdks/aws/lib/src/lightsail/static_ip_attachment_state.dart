// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StaticIpAttachment resources.
class const StaticIpAttachmentState({
  /// Name of the Lightsail instance to attach the IP to.
  final pulumi.Input<String?>? instanceName,

  /// Allocated static IP address.
  final pulumi.Input<String?>? ipAddress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the allocated static IP.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? staticIpName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': ?instanceName,
      'ipAddress': ?ipAddress,
      'region': ?region,
      'staticIpName': ?staticIpName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      staticIpName: pulumi.decodeOptionalInput(
        map['staticIpName'],
        pulumi.decodeString,
      ),
    );
  }
}
