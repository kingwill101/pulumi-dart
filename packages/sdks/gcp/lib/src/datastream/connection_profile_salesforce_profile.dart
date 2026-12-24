// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_salesforce_profile_oauth2_client_credentials.dart';
import 'connection_profile_salesforce_profile_user_credentials.dart';

class const ConnectionProfileSalesforceProfile({
  /// Domain for the Salesforce Org.
  required final pulumi.Input<String> domain,

  /// OAuth credentials to use for Salesforce authentication.
  /// Structure is documented below.
  final pulumi.Input<
    ConnectionProfileSalesforceProfileOauth2ClientCredentials?
  >?
  oauth2ClientCredentials,

  /// User credentials to use for Salesforce authentication.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileSalesforceProfileUserCredentials?>?
  userCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'oauth2ClientCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileSalesforceProfileOauth2ClientCredentials,
            Map<String, dynamic>
          >(oauth2ClientCredentials, (value) => value.toMap()),
      'userCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileSalesforceProfileUserCredentials,
            Map<String, dynamic>
          >(userCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      oauth2ClientCredentials: pulumi.decodeOptionalObjectInput(
        map['oauth2ClientCredentials'],
        ConnectionProfileSalesforceProfileOauth2ClientCredentials.fromMap,
      ),
      userCredentials: pulumi.decodeOptionalObjectInput(
        map['userCredentials'],
        ConnectionProfileSalesforceProfileUserCredentials.fromMap,
      ),
    );
  }
}
