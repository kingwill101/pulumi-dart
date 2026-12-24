// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_connection_connection_args_doc}
/// The set of arguments for Connection.
/// {@endtemplate}
/// {@macro pulumi_bot_connection_connection_args_doc}
class const ConnectionArgs({
  /// The name of the Bot Resource this connection will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> botName,

  /// The Client ID that will be used to authenticate with the service provider.
  required final pulumi.Input<String> clientId,

  /// The Client Secret that will be used to authenticate with the service provider.
  required final pulumi.Input<String> clientSecret,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Bot Connection. Changing this forces a new resource to be created. Must be globally unique.
  final pulumi.Input<String?>? name,

  /// A map of additional parameters to apply to the connection.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the resource group in which to create the Bot Connection. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The Scopes at which the connection should be applied.
  final pulumi.Input<String?>? scopes,

  /// The name of the service provider that will be associated with this connection. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serviceProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'location': ?location,
      'name': ?name,
      'parameters': ?parameters,
      'resourceGroupName': resourceGroupName,
      'scopes': ?scopes,
      'serviceProviderName': serviceProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(map['scopes'], pulumi.decodeString),
      serviceProviderName: pulumi.decodeInput(
        map['serviceProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
