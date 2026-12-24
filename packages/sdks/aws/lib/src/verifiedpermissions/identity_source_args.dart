// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_source_configuration.dart';

/// {@template pulumi_verifiedpermissions_identity_source_identity_source_args_doc}
/// The set of arguments for IdentitySource.
/// {@endtemplate}
/// {@macro pulumi_verifiedpermissions_identity_source_identity_source_args_doc}
class const IdentitySourceArgs({
  /// Details required to communicate with the identity provider (IdP) associated with this identity source. See Configuration below.
  required final pulumi.Input<IdentitySourceConfiguration> configuration,

  /// ID of the policy store in which you want to store this identity source.
  required final pulumi.Input<String> policyStoreId,

  /// Namespace and data type of the principals generated for identities authenticated by the new identity source.
  final pulumi.Input<String?>? principalEntityType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            IdentitySourceConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'policyStoreId': policyStoreId,
      'principalEntityType': ?principalEntityType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        IdentitySourceConfiguration.fromMap,
      ),
      policyStoreId: pulumi.decodeInput(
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
