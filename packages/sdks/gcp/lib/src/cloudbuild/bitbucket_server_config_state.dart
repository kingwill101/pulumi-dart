// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bitbucket_server_config_connected_repository.dart';
import 'bitbucket_server_config_secrets.dart';

/// Input properties used for looking up and filtering BitbucketServerConfig resources.
class const BitbucketServerConfigState({
  /// Immutable. API Key that will be attached to webhook. Once this field has been set, it cannot be changed.
  /// Changing this field will result in deleting/ recreating the resource.
  final pulumi.Input<String?>? apiKey,

  /// The ID to use for the BitbucketServerConfig, which will become the final component of the BitbucketServerConfig's resource name.
  final pulumi.Input<String?>? configId,

  /// Connected Bitbucket Server repositories for this config.
  /// Structure is documented below.
  final pulumi.Input<List<BitbucketServerConfigConnectedRepository>?>?
  connectedRepositories,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Immutable. The URI of the Bitbucket Server host. Once this field has been set, it cannot be changed.
  /// If you need to change it, please create another BitbucketServerConfig.
  final pulumi.Input<String?>? hostUri,

  /// The location of this bitbucket server config.
  final pulumi.Input<String?>? location,

  /// The resource name for the config.
  final pulumi.Input<String?>? name,

  /// The network to be used when reaching out to the Bitbucket Server instance. The VPC network must be enabled for private service connection.
  /// This should be set if the Bitbucket Server instance is hosted on-premises and not reachable by public internet. If this field is left empty,
  /// no network peering will occur and calls to the Bitbucket Server instance will be made over the public internet. Must be in the format
  /// projects/{project}/global/networks/{network}, where {project} is a project number or id and {network} is the name of a VPC network in the project.
  final pulumi.Input<String?>? peeredNetwork,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Secret Manager secrets needed by the config.
  /// Structure is documented below.
  final pulumi.Input<BitbucketServerConfigSecrets?>? secrets,

  /// SSL certificate to use for requests to Bitbucket Server. The format should be PEM format but the extension can be one of .pem, .cer, or .crt.
  final pulumi.Input<String?>? sslCa,

  /// Username of the account Cloud Build will use on Bitbucket Server.
  final pulumi.Input<String?>? username,

  /// Output only. UUID included in webhook requests. The UUID is used to look up the corresponding config.
  final pulumi.Input<String?>? webhookKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'configId': ?configId,
      'connectedRepositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<BitbucketServerConfigConnectedRepository>,
            List<Map<String, dynamic>>
          >(
            connectedRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  BitbucketServerConfigConnectedRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'hostUri': ?hostUri,
      'location': ?location,
      'name': ?name,
      'peeredNetwork': ?peeredNetwork,
      'project': ?project,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            BitbucketServerConfigSecrets,
            Map<String, dynamic>
          >(secrets, (value) => value.toMap()),
      'sslCa': ?sslCa,
      'username': ?username,
      'webhookKey': ?webhookKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      configId: pulumi.decodeOptionalInput(
        map['configId'],
        pulumi.decodeString,
      ),
      connectedRepositories: pulumi.decodeOptionalInput(
        map['connectedRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          BitbucketServerConfigConnectedRepository.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      hostUri: pulumi.decodeOptionalInput(map['hostUri'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peeredNetwork: pulumi.decodeOptionalInput(
        map['peeredNetwork'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secrets: pulumi.decodeOptionalObjectInput(
        map['secrets'],
        BitbucketServerConfigSecrets.fromMap,
      ),
      sslCa: pulumi.decodeOptionalInput(map['sslCa'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      webhookKey: pulumi.decodeOptionalInput(
        map['webhookKey'],
        pulumi.decodeString,
      ),
    );
  }
}
