// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServer.
class const GetServerResult({
  /// ARN of Transfer Server.
  final String? arn,

  /// ARN of any certificate.
  final String? certificate,

  /// Domain of the storage system that is used for file transfers.
  final String? domain,

  /// Endpoint of the Transfer Server (e.g., `s-12345678.server.transfer.REGION.amazonaws.com`).
  final String? endpoint,

  /// Type of endpoint that the server is connected to.
  final String? endpointType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Mode of authentication enabled for this service.
  final String? identityProviderType,

  /// ARN of the IAM role used to authenticate the user account with an `identityProviderType` of `API_GATEWAY`.
  final String? invocationRole,

  /// Type of IP addresses for the AWS Transfer Family endpoint.
  final String? ipAddressType,

  /// ARN of an IAM role that allows the service to write your SFTP users’ activity to your Amazon CloudWatch logs for monitoring and auditing purposes.
  final String? loggingRole,

  /// File transfer protocol or protocols over which your file transfer protocol client can connect to your server's endpoint.
  final List<String>? protocols,
  final String? region,

  /// Name of the security policy that is attached to the server.
  final String? securityPolicyName,
  final String? serverId,

  /// Set of ARNs of destinations that will receive structured logs from the transfer server such as CloudWatch Log Group ARNs.
  final List<String>? structuredLogDestinations,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// URL of the service endpoint used to authenticate users with an `identityProviderType` of `API_GATEWAY`.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificate': ?certificate,
      'domain': ?domain,
      'endpoint': ?endpoint,
      'endpointType': ?endpointType,
      'id': ?id,
      'identityProviderType': ?identityProviderType,
      'invocationRole': ?invocationRole,
      'ipAddressType': ?ipAddressType,
      'loggingRole': ?loggingRole,
      'protocols': ?protocols,
      'region': ?region,
      'securityPolicyName': ?securityPolicyName,
      'serverId': ?serverId,
      'structuredLogDestinations': ?structuredLogDestinations,
      'tags': ?tags,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      endpointType: pulumi.decodeOptional(
        map['endpointType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityProviderType: pulumi.decodeOptional(
        map['identityProviderType'],
        pulumi.decodeString,
      ),
      invocationRole: pulumi.decodeOptional(
        map['invocationRole'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptional(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      loggingRole: pulumi.decodeOptional(
        map['loggingRole'],
        pulumi.decodeString,
      ),
      protocols: pulumi.decodeOptional(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityPolicyName: pulumi.decodeOptional(
        map['securityPolicyName'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeOptional(map['serverId'], pulumi.decodeString),
      structuredLogDestinations: pulumi.decodeOptional(
        map['structuredLogDestinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
