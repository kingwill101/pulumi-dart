// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bitbucket_server_secrets.dart';

/// {@template pulumi_cloudbuild_v1_bitbucket_server_config_args_doc}
/// The set of arguments for BitbucketServerConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v1_bitbucket_server_config_args_doc}
class const BitbucketServerConfigArgs({
  /// Immutable. API Key that will be attached to webhook. Once this field has been set, it cannot be changed. If you need to change it, please create another BitbucketServerConfig.
  required final pulumi.Input<String> apiKey,

  /// Optional. The ID to use for the BitbucketServerConfig, which will become the final component of the BitbucketServerConfig's resource name. bitbucket_server_config_id must meet the following requirements: + They must contain only alphanumeric characters and dashes. + They can be 1-64 characters long. + They must begin and end with an alphanumeric character.
  final pulumi.Input<String?>? bitbucketServerConfigId,

  /// Time when the config was created.
  final pulumi.Input<String?>? createTime,

  /// Immutable. The URI of the Bitbucket Server host. Once this field has been set, it cannot be changed. If you need to change it, please create another BitbucketServerConfig.
  required final pulumi.Input<String> hostUri,
  final pulumi.Input<String?>? location,

  /// The resource name for the config.
  final pulumi.Input<String?>? name,

  /// Optional. The network to be used when reaching out to the Bitbucket Server instance. The VPC network must be enabled for private service connection. This should be set if the Bitbucket Server instance is hosted on-premises and not reachable by public internet. If this field is left empty, no network peering will occur and calls to the Bitbucket Server instance will be made over the public internet. Must be in the format `projects/{project}/global/networks/{network}`, where {project} is a project number or id and {network} is the name of a VPC network in the project.
  final pulumi.Input<String?>? peeredNetwork,

  /// Immutable. IP range within the peered network. This is specified in CIDR notation with a slash and the subnet prefix size. You can optionally specify an IP address before the subnet prefix value. e.g. `192.168.0.0/29` would specify an IP range starting at 192.168.0.0 with a 29 bit prefix size. `/16` would specify a prefix size of 16 bits, with an automatically determined IP within the peered VPC. If unspecified, a value of `/24` will be used. The field only has an effect if peered_network is set.
  final pulumi.Input<String?>? peeredNetworkIpRange,
  final pulumi.Input<String?>? project,

  /// Secret Manager secrets needed by the config.
  required final pulumi.Input<BitbucketServerSecrets> secrets,

  /// Optional. SSL certificate to use for requests to Bitbucket Server. The format should be PEM format but the extension can be one of .pem, .cer, or .crt.
  final pulumi.Input<String?>? sslCa,

  /// Username of the account Cloud Build will use on Bitbucket Server.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'bitbucketServerConfigId': ?bitbucketServerConfigId,
      'createTime': ?createTime,
      'hostUri': hostUri,
      'location': ?location,
      'name': ?name,
      'peeredNetwork': ?peeredNetwork,
      'peeredNetworkIpRange': ?peeredNetworkIpRange,
      'project': ?project,
      'secrets':
          pulumi.Input.mapInputValue<
            BitbucketServerSecrets,
            Map<String, dynamic>
          >(secrets, (value) => value.toMap()),
      'sslCa': ?sslCa,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      bitbucketServerConfigId: pulumi.decodeOptionalInput(
        map['bitbucketServerConfigId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peeredNetwork: pulumi.decodeOptionalInput(
        map['peeredNetwork'],
        pulumi.decodeString,
      ),
      peeredNetworkIpRange: pulumi.decodeOptionalInput(
        map['peeredNetworkIpRange'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secrets: pulumi.decodeObjectInput(
        map['secrets'],
        BitbucketServerSecrets.fromMap,
      ),
      sslCa: pulumi.decodeOptionalInput(map['sslCa'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
