// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_integration_google_workspace_google_domain_wide_delegation_service_account.dart';

class const ZeroTrustCasbIntegrationGoogleWorkspace({
  /// Authenticate with a service account granted domain-wide delegation.
  final pulumi.Input<
    ZeroTrustCasbIntegrationGoogleWorkspaceGoogleDomainWideDelegationServiceAccount?
  >?
  googleDomainWideDelegationServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleDomainWideDelegationServiceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationGoogleWorkspaceGoogleDomainWideDelegationServiceAccount,
            Map<String, dynamic>
          >(googleDomainWideDelegationServiceAccount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleDomainWideDelegationServiceAccount: pulumi.decodeOptionalObjectInput(
        map['googleDomainWideDelegationServiceAccount'],
        ZeroTrustCasbIntegrationGoogleWorkspaceGoogleDomainWideDelegationServiceAccount
            .fromMap,
      ),
    );
  }
}
