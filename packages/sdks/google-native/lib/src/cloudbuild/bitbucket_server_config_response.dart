// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bitbucket_server_repository_id_response.dart';
import 'bitbucket_server_secrets_response.dart';

/// BitbucketServerConfig represents the configuration for a Bitbucket Server.
class const BitbucketServerConfigResponse({
  /// Immutable. API Key that will be attached to webhook. Once this field has been set, it cannot be changed. If you need to change it, please create another BitbucketServerConfig.
  required final pulumi.Input<String> apiKey,

  /// Connected Bitbucket Server repositories for this config.
  required final pulumi.Input<List<BitbucketServerRepositoryIdResponse>>
  connectedRepositories,

  /// Time when the config was created.
  required final pulumi.Input<String> createTime,

  /// Immutable. The URI of the Bitbucket Server host. Once this field has been set, it cannot be changed. If you need to change it, please create another BitbucketServerConfig.
  required final pulumi.Input<String> hostUri,

  /// The resource name for the config.
  required final pulumi.Input<String> name,

  /// Optional. The network to be used when reaching out to the Bitbucket Server instance. The VPC network must be enabled for private service connection. This should be set if the Bitbucket Server instance is hosted on-premises and not reachable by public internet. If this field is left empty, no network peering will occur and calls to the Bitbucket Server instance will be made over the public internet. Must be in the format `projects/{project}/global/networks/{network}`, where {project} is a project number or id and {network} is the name of a VPC network in the project.
  required final pulumi.Input<String> peeredNetwork,

  /// Immutable. IP range within the peered network. This is specified in CIDR notation with a slash and the subnet prefix size. You can optionally specify an IP address before the subnet prefix value. e.g. `192.168.0.0/29` would specify an IP range starting at 192.168.0.0 with a 29 bit prefix size. `/16` would specify a prefix size of 16 bits, with an automatically determined IP within the peered VPC. If unspecified, a value of `/24` will be used. The field only has an effect if peered_network is set.
  required final pulumi.Input<String> peeredNetworkIpRange,

  /// Secret Manager secrets needed by the config.
  required final pulumi.Input<BitbucketServerSecretsResponse> secrets,

  /// Optional. SSL certificate to use for requests to Bitbucket Server. The format should be PEM format but the extension can be one of .pem, .cer, or .crt.
  required final pulumi.Input<String> sslCa,

  /// Username of the account Cloud Build will use on Bitbucket Server.
  required final pulumi.Input<String> username,

  /// UUID included in webhook requests. The UUID is used to look up the corresponding config.
  required final pulumi.Input<String> webhookKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'connectedRepositories':
          pulumi.Input.mapInputValue<
            List<BitbucketServerRepositoryIdResponse>,
            List<Map<String, dynamic>>
          >(
            connectedRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  BitbucketServerRepositoryIdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': createTime,
      'hostUri': hostUri,
      'name': name,
      'peeredNetwork': peeredNetwork,
      'peeredNetworkIpRange': peeredNetworkIpRange,
      'secrets':
          pulumi.Input.mapInputValue<
            BitbucketServerSecretsResponse,
            Map<String, dynamic>
          >(secrets, (value) => value.toMap()),
      'sslCa': sslCa,
      'username': username,
      'webhookKey': webhookKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      connectedRepositories: pulumi.decodeInput(
        map['connectedRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          BitbucketServerRepositoryIdResponse.fromMap,
        ),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      peeredNetwork: pulumi.decodeInput(
        map['peeredNetwork'],
        pulumi.decodeString,
      ),
      peeredNetworkIpRange: pulumi.decodeInput(
        map['peeredNetworkIpRange'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeObjectInput(
        map['secrets'],
        BitbucketServerSecretsResponse.fromMap,
      ),
      sslCa: pulumi.decodeInput(map['sslCa'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
      webhookKey: pulumi.decodeInput(map['webhookKey'], pulumi.decodeString),
    );
  }
}
