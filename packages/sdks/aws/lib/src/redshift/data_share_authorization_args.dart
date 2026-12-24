// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_data_share_authorization_data_share_authorization_args_doc}
/// The set of arguments for DataShareAuthorization.
/// {@endtemplate}
/// {@macro pulumi_redshift_data_share_authorization_data_share_authorization_args_doc}
class const DataShareAuthorizationArgs({
  /// Whether to allow write operations for a datashare.
  final pulumi.Input<bool?>? allowWrites,

  /// Identifier of the data consumer that is authorized to access the datashare. This identifier is an AWS account ID or a keyword, such as `ADX`.
  required final pulumi.Input<String> consumerIdentifier,

  /// ARN of the datashare that producers are to authorize sharing for.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> dataShareArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowWrites': ?allowWrites,
      'consumerIdentifier': consumerIdentifier,
      'dataShareArn': dataShareArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowWrites: pulumi.decodeOptionalInput(
        map['allowWrites'],
        pulumi.decodeBool,
      ),
      consumerIdentifier: pulumi.decodeInput(
        map['consumerIdentifier'],
        pulumi.decodeString,
      ),
      dataShareArn: pulumi.decodeInput(
        map['dataShareArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
