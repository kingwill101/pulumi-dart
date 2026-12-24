// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_block_public_access_options_timeouts.dart';

/// Input properties used for looking up and filtering VpcBlockPublicAccessOptions resources.
class const VpcBlockPublicAccessOptionsState({
  /// AWS account ID to which these options apply.
  final pulumi.Input<String?>? awsAccountId,

  /// AWS region to which these options apply.
  final pulumi.Input<String?>? awsRegion,

  /// Block mode. Needs to be one of `block-bidirectional`, `block-ingress`, `off`. If this resource is deleted, then this value will be set to `off` in the AWS account and region.
  final pulumi.Input<String?>? internetGatewayBlockMode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<VpcBlockPublicAccessOptionsTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'awsRegion': ?awsRegion,
      'internetGatewayBlockMode': ?internetGatewayBlockMode,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcBlockPublicAccessOptionsTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      internetGatewayBlockMode: pulumi.decodeOptionalInput(
        map['internetGatewayBlockMode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VpcBlockPublicAccessOptionsTimeouts.fromMap,
      ),
    );
  }
}
