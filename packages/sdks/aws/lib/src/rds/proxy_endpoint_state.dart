// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProxyEndpoint resources.
class const ProxyEndpointState({
  /// ARN for the proxy endpoint.
  final pulumi.Input<String?>? arn,

  /// Identifier for the proxy endpoint. An identifier must begin with a letter and must contain only ASCII letters, digits, and hyphens; it can't end with a hyphen or contain two consecutive hyphens.
  final pulumi.Input<String?>? dbProxyEndpointName,

  /// Name of the DB proxy associated with the DB proxy endpoint that you create.
  final pulumi.Input<String?>? dbProxyName,

  /// Endpoint that you can use to connect to the proxy. You include the endpoint value in the connection string for a database client application.
  final pulumi.Input<String?>? endpoint,

  /// Whether this endpoint is the default endpoint for the associated DB proxy.
  final pulumi.Input<bool?>? isDefault,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whether the DB proxy endpoint can be used for read/write or read-only operations. The default is `READ_WRITE`. Valid values are `READ_WRITE` and `READ_ONLY`.
  final pulumi.Input<String?>? targetRole,

  /// VPC ID of the DB proxy endpoint.
  final pulumi.Input<String?>? vpcId,

  /// One or more VPC security group IDs to associate with the new proxy.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,

  /// One or more VPC subnet IDs to associate with the new proxy.
  final pulumi.Input<List<String>?>? vpcSubnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dbProxyEndpointName': ?dbProxyEndpointName,
      'dbProxyName': ?dbProxyName,
      'endpoint': ?endpoint,
      'isDefault': ?isDefault,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetRole': ?targetRole,
      'vpcId': ?vpcId,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'vpcSubnetIds': ?vpcSubnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      dbProxyEndpointName: pulumi.decodeOptionalInput(
        map['dbProxyEndpointName'],
        pulumi.decodeString,
      ),
      dbProxyName: pulumi.decodeOptionalInput(
        map['dbProxyName'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRole: pulumi.decodeOptionalInput(
        map['targetRole'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcSubnetIds: pulumi.decodeOptionalInput(
        map['vpcSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
