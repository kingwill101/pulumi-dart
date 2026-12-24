// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consent_link_parameter_definition.dart';

/// {@template pulumi_web_list_connection_consent_links_args_doc}
/// Arguments for listConnectionConsentLinks.
/// {@endtemplate}
/// {@macro pulumi_web_list_connection_consent_links_args_doc}
class const ListConnectionConsentLinksArgs({
  /// Connection name
  required final pulumi.Input<String> connectionName,

  /// Collection of resources
  final pulumi.Input<List<ConsentLinkParameterDefinition>?>? parameters,

  /// The resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Subscription Id
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConsentLinkParameterDefinition>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ConsentLinkParameterDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ConsentLinkParameterDefinition.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
