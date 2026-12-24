// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_key_store_xks_proxy_authentication_credential.dart';

/// {@template pulumi_kms_custom_key_store_custom_key_store_args_doc}
/// The set of arguments for CustomKeyStore.
/// {@endtemplate}
/// {@macro pulumi_kms_custom_key_store_custom_key_store_args_doc}
class const CustomKeyStoreArgs({
  /// Cluster ID of CloudHSM. Applies when `customKeyStoreType` is `AWS_CLOUDHSM`.
  final pulumi.Input<String?>? cloudHsmClusterId,

  /// Unique name for Custom Key Store.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> customKeyStoreName,

  /// Type of key store to create. Valid values are `AWS_CLOUDHSM` and `EXTERNAL_KEY_STORE`. If omitted, AWS will default the value to `AWS_CLOUDHSM`.
  final pulumi.Input<String?>? customKeyStoreType,

  /// Password for the `kmsuser` of an AWS CloudHSM key store. Applies when `customKeyStoreType` is `AWS_CLOUDHSM`.
  final pulumi.Input<String?>? keyStorePassword,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Certificate for an AWS CloudHSM key store. Applies when `customKeyStoreType` is `AWS_CLOUDHSM`.
  final pulumi.Input<String?>? trustAnchorCertificate,

  /// Authentication credential for the external key store proxy (XKS proxy). Applies when `customKeyStoreType` is `EXTERNAL_KEY_STORE`. See `xksProxyAuthenticationCredential` block below.
  final pulumi.Input<CustomKeyStoreXksProxyAuthenticationCredential?>?
  xksProxyAuthenticationCredential,

  /// How AWS KMS communicates with the external key store proxy. Applies when `customKeyStoreType` is `EXTERNAL_KEY_STORE`.
  final pulumi.Input<String?>? xksProxyConnectivity,

  /// Endpoint that AWS KMS uses to send requests to the external key store proxy (XKS proxy). Applies when `customKeyStoreType` is `EXTERNAL_KEY_STORE`.
  final pulumi.Input<String?>? xksProxyUriEndpoint,

  /// Base path to the proxy APIs for this external key store. To find this value, see the documentation for your external key store proxy. Applies when `customKeyStoreType` is `EXTERNAL_KEY_STORE`.
  final pulumi.Input<String?>? xksProxyUriPath,

  /// Name of the Amazon VPC endpoint service for interface endpoints that is used to communicate with your external key store proxy (XKS proxy). Applies when `customKeyStoreType` is `EXTERNAL_KEY_STORE` and required when `xksProxyConnectivity` is `VPC_ENDPOINT_SERVICE`.
  final pulumi.Input<String?>? xksProxyVpcEndpointServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudHsmClusterId': ?cloudHsmClusterId,
      'customKeyStoreName': customKeyStoreName,
      'customKeyStoreType': ?customKeyStoreType,
      'keyStorePassword': ?keyStorePassword,
      'region': ?region,
      'trustAnchorCertificate': ?trustAnchorCertificate,
      'xksProxyAuthenticationCredential':
          ?pulumi.Input.mapOptionalInputValue<
            CustomKeyStoreXksProxyAuthenticationCredential,
            Map<String, dynamic>
          >(xksProxyAuthenticationCredential, (value) => value.toMap()),
      'xksProxyConnectivity': ?xksProxyConnectivity,
      'xksProxyUriEndpoint': ?xksProxyUriEndpoint,
      'xksProxyUriPath': ?xksProxyUriPath,
      'xksProxyVpcEndpointServiceName': ?xksProxyVpcEndpointServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudHsmClusterId: pulumi.decodeOptionalInput(
        map['cloudHsmClusterId'],
        pulumi.decodeString,
      ),
      customKeyStoreName: pulumi.decodeInput(
        map['customKeyStoreName'],
        pulumi.decodeString,
      ),
      customKeyStoreType: pulumi.decodeOptionalInput(
        map['customKeyStoreType'],
        pulumi.decodeString,
      ),
      keyStorePassword: pulumi.decodeOptionalInput(
        map['keyStorePassword'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      trustAnchorCertificate: pulumi.decodeOptionalInput(
        map['trustAnchorCertificate'],
        pulumi.decodeString,
      ),
      xksProxyAuthenticationCredential: pulumi.decodeOptionalObjectInput(
        map['xksProxyAuthenticationCredential'],
        CustomKeyStoreXksProxyAuthenticationCredential.fromMap,
      ),
      xksProxyConnectivity: pulumi.decodeOptionalInput(
        map['xksProxyConnectivity'],
        pulumi.decodeString,
      ),
      xksProxyUriEndpoint: pulumi.decodeOptionalInput(
        map['xksProxyUriEndpoint'],
        pulumi.decodeString,
      ),
      xksProxyUriPath: pulumi.decodeOptionalInput(
        map['xksProxyUriPath'],
        pulumi.decodeString,
      ),
      xksProxyVpcEndpointServiceName: pulumi.decodeOptionalInput(
        map['xksProxyVpcEndpointServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
