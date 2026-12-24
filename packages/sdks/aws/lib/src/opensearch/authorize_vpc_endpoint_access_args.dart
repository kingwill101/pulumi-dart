// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_opensearch_authorize_vpc_endpoint_access_authorize_vpc_endpoint_access_args_doc}
/// The set of arguments for AuthorizeVpcEndpointAccess.
/// {@endtemplate}
/// {@macro pulumi_opensearch_authorize_vpc_endpoint_access_authorize_vpc_endpoint_access_args_doc}
class const AuthorizeVpcEndpointAccessArgs({
  /// AWS account ID to grant access to.
  required final pulumi.Input<String> account,

  /// Name of OpenSearch Service domain to provide access to.
  required final pulumi.Input<String> domainName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': account,
      'domainName': domainName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeInput(map['account'], pulumi.decodeString),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
