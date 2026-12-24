// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_source_configuration.dart';

/// Input properties used for looking up and filtering IdentitySource resources.
class const IdentitySourceState({
  /// Details required to communicate with the identity provider (IdP) associated with this identity source. See Configuration below.
  final pulumi.Input<IdentitySourceConfiguration?>? configuration,

  /// ID of the policy store in which you want to store this identity source.
  final pulumi.Input<String?>? policyStoreId,

  /// Namespace and data type of the principals generated for identities authenticated by the new identity source.
  final pulumi.Input<String?>? principalEntityType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            IdentitySourceConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'policyStoreId': ?policyStoreId,
      'principalEntityType': ?principalEntityType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        IdentitySourceConfiguration.fromMap,
      ),
      policyStoreId: pulumi.decodeOptionalInput(
        map['policyStoreId'],
        pulumi.decodeString,
      ),
      principalEntityType: pulumi.decodeOptionalInput(
        map['principalEntityType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
