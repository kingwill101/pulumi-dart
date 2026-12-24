// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorize_vpc_endpoint_access_authorized_principal.dart';

/// Input properties used for looking up and filtering AuthorizeVpcEndpointAccess resources.
class const AuthorizeVpcEndpointAccessState({
  /// AWS account ID to grant access to.
  final pulumi.Input<String?>? account,

  /// Information about the Amazon Web Services account or service that was provided access to the domain. See `authorizedPrincipal` Block for further details.
  final pulumi.Input<List<AuthorizeVpcEndpointAccessAuthorizedPrincipal>?>?
  authorizedPrincipals,

  /// Name of OpenSearch Service domain to provide access to.
  final pulumi.Input<String?>? domainName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': ?account,
      'authorizedPrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthorizeVpcEndpointAccessAuthorizedPrincipal>,
            List<Map<String, dynamic>>
          >(
            authorizedPrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorizeVpcEndpointAccessAuthorizedPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domainName': ?domainName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeOptionalInput(map['account'], pulumi.decodeString),
      authorizedPrincipals: pulumi.decodeOptionalInput(
        map['authorizedPrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthorizeVpcEndpointAccessAuthorizedPrincipal.fromMap,
        ),
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
