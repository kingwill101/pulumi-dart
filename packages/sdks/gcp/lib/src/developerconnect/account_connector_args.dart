// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_connector_custom_oauth_config.dart';
import 'account_connector_provider_oauth_config.dart';
import 'account_connector_proxy_config.dart';

/// {@template pulumi_developerconnect_account_connector_account_connector_args_doc}
/// The set of arguments for AccountConnector.
/// {@endtemplate}
/// {@macro pulumi_developerconnect_account_connector_account_connector_args_doc}
class const AccountConnectorArgs({
  /// The ID to use for the AccountConnector, which will become the final
  /// component of the AccountConnector's resource name. Its format should adhere
  /// to https://google.aip.dev/122#resource-id-segments Names must be unique
  /// per-project per-location.
  required final pulumi.Input<String> accountConnectorId,

  /// Allows users to store small amounts of arbitrary data.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Message for a customized OAuth config.
  /// Structure is documented below.
  final pulumi.Input<AccountConnectorCustomOauthConfig?>? customOauthConfig,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// This checksum is computed by the server based on the value of other
  /// fields, and may be sent on update and delete requests to ensure the
  /// client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Labels as key value pairs
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// ProviderOAuthConfig is the OAuth config for a provider.
  /// Structure is documented below.
  final pulumi.Input<AccountConnectorProviderOauthConfig?>? providerOauthConfig,

  /// The proxy configuration.
  /// Structure is documented below.
  final pulumi.Input<AccountConnectorProxyConfig?>? proxyConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountConnectorId': accountConnectorId,
      'annotations': ?annotations,
      'customOauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AccountConnectorCustomOauthConfig,
            Map<String, dynamic>
          >(customOauthConfig, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'providerOauthConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AccountConnectorProviderOauthConfig,
            Map<String, dynamic>
          >(providerOauthConfig, (value) => value.toMap()),
      'proxyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AccountConnectorProxyConfig,
            Map<String, dynamic>
          >(proxyConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountConnectorId: pulumi.decodeInput(
        map['accountConnectorId'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customOauthConfig: pulumi.decodeOptionalObjectInput(
        map['customOauthConfig'],
        AccountConnectorCustomOauthConfig.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      providerOauthConfig: pulumi.decodeOptionalObjectInput(
        map['providerOauthConfig'],
        AccountConnectorProviderOauthConfig.fromMap,
      ),
      proxyConfig: pulumi.decodeOptionalObjectInput(
        map['proxyConfig'],
        AccountConnectorProxyConfig.fromMap,
      ),
    );
  }
}
