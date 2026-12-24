// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DataShareAuthorization resources.
class const DataShareAuthorizationState({
  /// Whether to allow write operations for a datashare.
  final pulumi.Input<bool?>? allowWrites,

  /// Identifier of the data consumer that is authorized to access the datashare. This identifier is an AWS account ID or a keyword, such as `ADX`.
  final pulumi.Input<String?>? consumerIdentifier,

  /// ARN of the datashare that producers are to authorize sharing for.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? dataShareArn,

  /// Identifier of a datashare to show its managing entity.
  final pulumi.Input<String?>? managedBy,

  /// ARN of the producer.
  final pulumi.Input<String?>? producerArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowWrites': ?allowWrites,
      'consumerIdentifier': ?consumerIdentifier,
      'dataShareArn': ?dataShareArn,
      'managedBy': ?managedBy,
      'producerArn': ?producerArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowWrites: pulumi.decodeOptionalInput(
        map['allowWrites'],
        pulumi.decodeBool,
      ),
      consumerIdentifier: pulumi.decodeOptionalInput(
        map['consumerIdentifier'],
        pulumi.decodeString,
      ),
      dataShareArn: pulumi.decodeOptionalInput(
        map['dataShareArn'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      producerArn: pulumi.decodeOptionalInput(
        map['producerArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
