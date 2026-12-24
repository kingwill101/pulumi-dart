// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The access key directly from target resource properties, which target service is Azure Resource, such as Microsoft.Storage
class const AccessKeyInfoBaseResponse({
  /// Optional. Indicates how to configure authentication. If optInAllAuth, service linker configures authentication such as enabling identity on source resource and granting RBAC roles. If optOutAllAuth, opt out authentication setup. Default is optInAllAuth.
  final pulumi.Input<String?>? authMode,

  /// The authentication type.
  /// Expected value is 'accessKey'.
  required final pulumi.Input<String> authType,

  /// Permissions of the accessKey. `Read` and `Write` are for Azure Cosmos DB and Azure App Configuration, `Listen`, `Send` and `Manage` are for Azure Event Hub and Azure Service Bus.
  final pulumi.Input<List<String>?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': ?authMode,
      'authType': authType,
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeOptionalInput(
        map['authMode'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
