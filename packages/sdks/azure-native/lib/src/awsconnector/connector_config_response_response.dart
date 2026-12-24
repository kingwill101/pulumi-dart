// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ConnectorConfigResponse
class const ConnectorConfigResponseResponse({
  /// &lt;p&gt;A unique code associated with the cluster for registration purposes.&lt;/p&gt;
  final pulumi.Input<String?>? activationCode,

  /// &lt;p&gt;The expiration time of the connected cluster. The cluster's YAML file must be applied through the native provider.&lt;/p&gt;
  final pulumi.Input<String?>? activationExpiry,

  /// &lt;p&gt;A unique ID associated with the cluster for registration purposes.&lt;/p&gt;
  final pulumi.Input<String?>? activationId,

  /// &lt;p&gt;The cluster's cloud service provider.&lt;/p&gt;
  final pulumi.Input<String?>? provider,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the role to communicate with services from the connected Kubernetes cluster.&lt;/p&gt;
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationCode': ?activationCode,
      'activationExpiry': ?activationExpiry,
      'activationId': ?activationId,
      'provider': ?provider,
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationCode: pulumi.decodeOptionalInput(
        map['activationCode'],
        pulumi.decodeString,
      ),
      activationExpiry: pulumi.decodeOptionalInput(
        map['activationExpiry'],
        pulumi.decodeString,
      ),
      activationId: pulumi.decodeOptionalInput(
        map['activationId'],
        pulumi.decodeString,
      ),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
