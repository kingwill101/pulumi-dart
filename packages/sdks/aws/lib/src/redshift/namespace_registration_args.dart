// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_namespace_registration_namespace_registration_args_doc}
/// The set of arguments for NamespaceRegistration.
/// {@endtemplate}
/// {@macro pulumi_redshift_namespace_registration_namespace_registration_args_doc}
class const NamespaceRegistrationArgs({
  /// Consumer identifier for the registration. Typically in the format `DataCatalog/&lt;account-id&gt;`.
  required final pulumi.Input<String> consumerIdentifier,

  /// Type of namespace being registered. Valid values: `serverless`, `provisioned`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> namespaceType,

  /// Identifier of the provisioned cluster. Required when `namespaceType` is `provisioned`.
  final pulumi.Input<String?>? provisionedClusterIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the serverless namespace. Required when `namespaceType` is `serverless`. Can be either the namespace name or namespace ID (UUID).
  final pulumi.Input<String?>? serverlessNamespaceIdentifier,

  /// Identifier of the serverless workgroup. Required when `namespaceType` is `serverless`.
  final pulumi.Input<String?>? serverlessWorkgroupIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerIdentifier': consumerIdentifier,
      'namespaceType': namespaceType,
      'provisionedClusterIdentifier': ?provisionedClusterIdentifier,
      'region': ?region,
      'serverlessNamespaceIdentifier': ?serverlessNamespaceIdentifier,
      'serverlessWorkgroupIdentifier': ?serverlessWorkgroupIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerIdentifier: pulumi.decodeInput(
        map['consumerIdentifier'],
        pulumi.decodeString,
      ),
      namespaceType: pulumi.decodeInput(
        map['namespaceType'],
        pulumi.decodeString,
      ),
      provisionedClusterIdentifier: pulumi.decodeOptionalInput(
        map['provisionedClusterIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverlessNamespaceIdentifier: pulumi.decodeOptionalInput(
        map['serverlessNamespaceIdentifier'],
        pulumi.decodeString,
      ),
      serverlessWorkgroupIdentifier: pulumi.decodeOptionalInput(
        map['serverlessWorkgroupIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
