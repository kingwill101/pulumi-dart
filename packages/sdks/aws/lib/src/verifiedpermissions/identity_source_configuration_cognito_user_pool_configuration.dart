// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_source_configuration_cognito_user_pool_configuration_group_configuration.dart';

class const IdentitySourceConfigurationCognitoUserPoolConfiguration({
  /// Unique application client IDs that are associated with the specified Amazon Cognito user pool.
  final pulumi.Input<List<String>?>? clientIds,

  /// Type of entity that a policy store maps to groups from an Amazon Cognito user pool identity source. See Group Configuration below.
  final pulumi.Input<
    IdentitySourceConfigurationCognitoUserPoolConfigurationGroupConfiguration?
  >?
  groupConfiguration,

  /// ARN of the Amazon Cognito user pool that contains the identities to be authorized.
  required final pulumi.Input<String> userPoolArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIds': ?clientIds,
      'groupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySourceConfigurationCognitoUserPoolConfigurationGroupConfiguration,
            Map<String, dynamic>
          >(groupConfiguration, (value) => value.toMap()),
      'userPoolArn': userPoolArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIds: pulumi.decodeOptionalInput(
        map['clientIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupConfiguration: pulumi.decodeOptionalObjectInput(
        map['groupConfiguration'],
        IdentitySourceConfigurationCognitoUserPoolConfigurationGroupConfiguration
            .fromMap,
      ),
      userPoolArn: pulumi.decodeInput(map['userPoolArn'], pulumi.decodeString),
    );
  }
}
